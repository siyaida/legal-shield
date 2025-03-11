import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/models/chat_message/chat_message_model.dart';
import 'package:legal_shield/models/consultation/consultation_model.dart';
import 'package:legal_shield/models/user/user_model.dart';
import 'package:legal_shield/network/api_service.dart';
import 'package:legal_shield/network/fire_queries.dart';
import 'package:legal_shield/network/my_collections.dart';
import 'package:legal_shield/providers/user_provider.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/utils/shared_pref.dart';

import '../../helper/my_factory.dart';
import '../../network/my_fields.dart';
import '../../widgets/chat_bubble.dart';
import '../../widgets/chat_editor.dart';
import '../../widgets/custom_firestore_query_builder.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({
    super.key,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> with WidgetsBindingObserver {
  late ScrollController _scrollController;
  late TextEditingController _controller;
  bool _isSendButtonActive = true;
  late Query<ChatMessageModel> _messagesQuery;

  ConsultationModel? get _consultation => MySharedPreferences.consultation;
  bool get _hasConsultation => _consultation != null;
  UserProvider get _userProvider => context.userProvider;
  String get _userId => MySharedPreferences.user!.id!;
  String get _message => _controller.text.trim();
  DocumentReference<ConsultationModel> get _consultationRef => FirebaseFirestore.instance.consultations.doc(_userId);
  CollectionReference<Map<String, dynamic>> get _messagesRef => _consultationRef.collection(MyCollections.messages);
  CollectionReference<ChatMessageModel> get _messagesRefConverted => _messagesRef.withConverter<ChatMessageModel>(
        fromFirestore: (snapshot, _) => ChatMessageModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );

  void _sendMessage() {
    var messageJson = ChatMessageModel(
      id: MyFactory.generateId,
      msg: _message,
      senderId: _userId,
    ).toJson();
    messageJson[MyFields.createTime] = FieldValue.serverTimestamp();
    _messagesRef.doc(messageJson['id']).set(messageJson);
    if (!_consultation!.adminInChat) {
      _consultationRef.update({
        MyFields.unreadCount: FieldValue.increment(1),
        MyFields.lastClientMsg: _message,
      });
    } else {
      _consultationRef.update({
        MyFields.lastClientMsg: _message,
        MyFields.lastClientMsgTime: FieldValue.serverTimestamp(),
      });
    }
    _controller.clear();
  }

  void _updateInChat(bool inChat) {
    if (_hasConsultation) {
      _consultationRef.update({
        MyFields.clientInChat: inChat,
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _messagesQuery = _messagesRefConverted.orderBy(MyFields.createTime, descending: true);
    _scrollController = ScrollController();
    _controller = TextEditingController();
    WidgetsBinding.instance.addObserver(this);
    _updateInChat(true);

    _controller.addListener(() {
      final text = _message;
      if (text.isEmpty) {
        setState(() {
          _isSendButtonActive = false;
        });
      }
      if (text.isNotEmpty && !_isSendButtonActive) {
        setState(() {
          _isSendButtonActive = true;
        });
      }
    });
    _consultationRef.snapshots().listen((snapshot) {
      if (snapshot.exists) {
        final consultation = snapshot.data();
        MySharedPreferences.consultation = consultation;
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _controller.dispose();
    WidgetsBinding.instance.removeObserver(this);
    _updateInChat(false);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _updateInChat(true);
    } else {
      _updateInChat(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.appLocalization.consultation),
      ),
      body: CustomFirestoreQueryBuilder(
        query: _messagesQuery,
        withBackgroundColor: true,
        onComplete: (context, snapshot) {
          return GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: Scaffold(
              body: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: ListView.separated(
                        controller: _scrollController,
                        itemCount: snapshot.docs.length,
                        reverse: true,
                        separatorBuilder: (context, index) => const SizedBox(height: 10),
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                        itemBuilder: (context, index) {
                          if (snapshot.hasMore && index + 1 == snapshot.docs.length) {
                            snapshot.fetchMore();
                          }

                          if (index == snapshot.docs.length) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 40),
                              child: context.loaders.circular(),
                            );
                          }

                          final data = snapshot.docs[index].data();

                          return Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 800),
                              child: ChatBubble(
                                data.msg,
                                isMe: data.senderId == _userId,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  ChatEditor(
                    controller: _controller,
                    onPressed: _message.isNotEmpty
                        ? () async {
                            if (!_hasConsultation) {
                              await ApiService.fetch(
                                context,
                                callBack: () async {
                                  final id = _userProvider.userUid;
                                  final data = ConsultationModel(
                                    id: _userProvider.userUid,
                                    user: LightUserModel(
                                      id: id,
                                      displayName: _userProvider.userModel.displayName,
                                    ),
                                    clientInChat: true,
                                    clientDeviceToken: _userProvider.userModel.deviceToken,
                                    createdAt: kNowDate,
                                  );
                                  await FirebaseFirestore.instance.consultations.doc(id).set(data);
                                  MySharedPreferences.consultation = data;
                                  if (context.mounted) {
                                    context.navigate((context) {
                                      return const ChatScreen();
                                    });
                                  }
                                },
                              );
                            }
                            _sendMessage();
                            if (_scrollController.hasClients) {
                              _scrollController.animateTo(
                                _scrollController.position.minScrollExtent,
                                duration: const Duration(milliseconds: 350),
                                curve: Curves.easeIn,
                              );
                            }
                          }
                        : null,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
