import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:legal_shield/alerts/errors/app_error_widget.dart';
import 'package:legal_shield/models/ritual/ritual_model.dart';
import 'package:legal_shield/network/api_service.dart';
import 'package:legal_shield/network/fire_queries.dart';
import 'package:legal_shield/screens/haj_and_omra_rituals/widgets/video_player_builder.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/utils/my_theme.dart';
import 'package:legal_shield/widgets/custom_future_builder.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

import '../../network/my_fields.dart';
import '../../widgets/base_expansion_tile.dart';

class HajAndOmraRituals extends StatefulWidget {
  const HajAndOmraRituals({super.key});

  @override
  State<HajAndOmraRituals> createState() => _HajAndOmraRitualsState();
}

class _HajAndOmraRitualsState extends State<HajAndOmraRituals> {
  var _isHaj = true;
  var pauseVide = false;
  late Future<QuerySnapshot<RitualModel>> _future;

  void _initialize() {
    _future = (_isHaj ? kFirebaseInstant.hajRituals : kFirebaseInstant.omraRituals)
        .orderBy(MyFields.order, descending: false)
        .withConverter<RitualModel>(
          fromFirestore: (snapshot, _) => RitualModel.fromJson(snapshot.data()!),
          toFirestore: (snapshot, _) => snapshot.toJson(),
        )
        .get();
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.appLocalization.hajAndOmraRituals),
      ),
      body: CustomFutureBuilder(
        future: _future,
        onComplete: (context, snapshot) {
          final docs = snapshot.data!.docs;
          return Column(
            children: [
              Center(
                child: SizedBox(
                  height: 35,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: context.colorPalette.grey8E8,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ToggleButtons(
                      constraints: const BoxConstraints(
                        minWidth: 200,
                        minHeight: 35.0,
                      ),
                      isSelected: [_isHaj, !_isHaj],
                      fillColor: context.colorPalette.primary,
                      selectedColor: context.colorPalette.white,
                      color: context.colorPalette.secondary,
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        fontFamily: MyTheme.fontFamily,
                      ),
                      borderRadius: BorderRadius.circular(10),
                      onPressed: (value) {
                        setState(() {
                          _isHaj = value == 0;
                          _initialize();
                        });
                      },
                      children: [
                        Text(
                          context.appLocalization.hajRituals,
                        ),
                        Text(
                          context.appLocalization.omraRituals,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                key: ValueKey(_isHaj),
                child: ListView.separated(
                  itemCount: docs.length,
                  padding: const EdgeInsets.all(kScreenMargin),
                  separatorBuilder: (context, index) => const SizedBox(
                    height: 10,
                  ),
                  itemBuilder: (context, index) {
                    final data = docs[index].data();
                    final id = data.id;
                    var pauseVideo = data.pauseVideo;
                    print("pauseVideo:: ${pauseVideo}");

                    return BaseExpansionTile(
                      title: data.title,
                      startValue: index == 0 ? 1 : 0,
                      onExpansionChanged: (value) {
                        setState(() {
                          pauseVide = true;
                          pauseVideo = true;
                          // for (var e in docs) {
                          //   e.data().pauseVideo = false;
                          // }
                        });
                      },
                      child: Column(
                        children: [
                          if (data.videoURL != null)
                            VideoBuilder(
                              url: data.videoURL!,
                              pauseVideo: data.pauseVideo,
                              autoPlay: false,
                            ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Html(
                              data: data.content,
                            ),
                          ),
                          if (index != docs.length - 1)
                            FilledButton.icon(
                              onPressed: () {},
                              style: FilledButton.styleFrom(
                                backgroundColor: context.colorPalette.primary,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                minimumSize: const Size.fromHeight(42),
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    bottom: Radius.circular(10),
                                  ),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  fontFamily: MyTheme.fontFamily,
                                ),
                              ),
                              icon: Text(context.appLocalization.nextStep),
                              label: const CustomSvg(MyIcons.tickCircleWhite),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
        onError: (error) {
          return AppErrorWidget(
            error: error,
            onRetry: () {
              setState(() {
                _initialize();
              });
            },
          );
        },
      ),
    );
  }
}
