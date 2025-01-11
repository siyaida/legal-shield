import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/network/my_fields.dart';
import 'package:legal_shield/providers/user_provider.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_images.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/widgets/kaaba_scaffold.dart';
import 'package:legal_shield/widgets/notifications_button.dart';

import '../helper/my_factory.dart';
import '../models/message/message_model.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/chat_editor.dart';
import '../widgets/custom_firestore_query_builder.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> with AutomaticKeepAliveClientMixin {
  late ScrollController _scrollController;
  late TextEditingController _controller;
  bool _isSendButtonActive = true;

  UserProvider get _userProvider => context.userProvider;
  CollectionReference<MessageModel> get _messagesRef => _userProvider.messagesCollectionRef;

  void _sendMessage() {
    var messageJson = MessageModel(
      id: MyFactory.generateId,
      prompt: _controller.text,
      createTime: DateTime.now(),
    ).toJson();
    _messagesRef.doc(messageJson['id']).set(MessageModel.fromJson(messageJson));
    setState(() {
      _controller.clear();
    });
  }

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _controller = TextEditingController();
    _controller.addListener(() {
      final text = _controller.text;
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
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final emptyMessages = [
      MessageModel(
        prompt: context.appLocalization.emptyMsgPrompt1,
        response: context.appLocalization.emptyMsgResponse1,
      ),
      MessageModel(
        prompt: context.appLocalization.emptyMsgPrompt2,
        response: context.appLocalization.emptyMsgResponse2,
      ),
    ];
    super.build(context);
    return CustomFirestoreQueryBuilder(
      query: _messagesRef.orderBy(MyFields.createTime, descending: true),
      withBackgroundColor: true,
      onComplete: (context, snapshot) {
        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: KaabaScaffold(
            appBar: AppBar(
              centerTitle: false,
              leadingWidth: 45,
              leading: Padding(
                padding: const EdgeInsetsDirectional.only(start: 10),
                child: Image.asset(
                  MyImages.robot,
                  width: 45,
                  height: 45,
                ),
              ),
              title: Text(context.appLocalization.legalHelper),
              actions: const [
                NotificationsButton(),
              ],
            ),
            body: Column(
              children: [
                Expanded(
                  child: snapshot.docs.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.all(kScreenMargin),
                          child: Column(
                            children: [
                              Column(
                                children: [
                                  ChatBubble(
                                    emptyMessages[0].prompt,
                                    isMe: true,
                                  ),
                                  ChatBubble(
                                    emptyMessages[0].response,
                                    isMe: false,
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  ChatBubble(
                                    emptyMessages[1].prompt,
                                    isMe: true,
                                  ),
                                  ChatBubble(
                                    emptyMessages[1].response,
                                    isMe: false,
                                  ),
                                ],
                              ),
                            ],
                            // children: [
                            //   const Icon(Icons.message),
                            //   Padding(
                            //     padding: const EdgeInsets.only(bottom: 10, top: 15),
                            //     child: Text(
                            //       context.appLocalization.assistanceTitle,
                            //       style: const TextStyle(
                            //         fontWeight: FontWeight.bold,
                            //         fontSize: 16,
                            //       ),
                            //       textAlign: TextAlign.center,
                            //     ),
                            //   ),
                            //   Text(
                            //     context.appLocalization.assistanceBody,
                            //     textAlign: TextAlign.center,
                            //   ),
                            // ],
                          ),
                        )
                      : ListView.separated(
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

                            final message = snapshot.docs[index].data();

                            return Column(
                              children: [
                                ChatBubble(
                                  message.prompt,
                                  isMe: true,
                                ),
                                ChatBubble(
                                  message.response,
                                  isMe: false,
                                  hasError: message.status?.state == "ERROR",
                                ),
                              ],
                            );
                          },
                        ),
                ),
                ChatEditor(
                  controller: _controller,
                  onPressed: _controller.text.trim().isNotEmpty
                      ? () async {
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
    );
  }

  @override
  bool get wantKeepAlive => true;
}
