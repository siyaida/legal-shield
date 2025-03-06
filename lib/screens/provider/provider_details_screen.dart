import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/network/fire_queries.dart';
import 'package:legal_shield/network/my_fields.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/base_header.dart';
import 'package:legal_shield/widgets/base_icon_button.dart';
import 'package:legal_shield/widgets/image_viewer.dart';
import 'package:legal_shield/widgets/legal_scaffold.dart';

import '../../alerts/errors/app_error_widget.dart';
import '../../controllers/map_controller.dart';
import '../../helper/launcher_service.dart';
import '../../models/provider/provider_model.dart';
import '../../network/api_service.dart';
import '../../utils/dimensions.dart';
import '../../utils/my_theme.dart';
import '../../widgets/custom_future_builder.dart';
import '../../widgets/custom_network_image.dart';
import '../../widgets/location_widget.dart';
import '../../widgets/map_bubble.dart';
import '../../widgets/provider_card.dart';

class ProviderDetailsScreen extends StatefulWidget {
  final ProviderModel? provider;
  final String? id;

  const ProviderDetailsScreen({
    super.key,
    this.provider,
    this.id,
  });

  @override
  State<ProviderDetailsScreen> createState() => _ProviderDetailsScreenState();
}

class _ProviderDetailsScreenState extends State<ProviderDetailsScreen> {
  late Future<List<dynamic>> _futures;
  late Future<QuerySnapshot<ProviderModel>> _moreProvidersFuture;

  void _initialize() {
    _futures = ApiService.build(
      callBack: () async {
        late Future<ProviderModel> providerFuture;
        if (widget.provider != null) {
          providerFuture = Future.value(widget.provider);
        } else {
          providerFuture = FirebaseFirestore.instance.providers.doc(widget.id).get().then((value) => value.data()!);
        }
        return Future.wait([providerFuture]);
      },
    );
  }

  void _initMoreProviders() {
    _moreProvidersFuture = ApiService.build(
      callBack: () async {
        final providerFuture = FirebaseFirestore.instance.providers.limit(10).where(MyFields.id, isNotEqualTo: widget.provider?.id ?? widget.id).get();
        return providerFuture;
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _initialize();
    _initMoreProviders();
  }

  @override
  Widget build(BuildContext context) {
    return CustomFutureBuilder(
      future: _futures,
      withBackgroundColor: true,
      onComplete: (context, snapshot) {
        final provider = snapshot.data![0] as ProviderModel;
        return LegalScaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 220,
                pinned: true,
                stretch: true,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  background: Padding(
                    padding: const EdgeInsets.only(bottom: kScreenMargin),
                    child: StatefulBuilder(
                      builder: (context, setState) {
                        final images = provider.images == null || provider.images!.isEmpty ? [provider.thumbnail!] : provider.images!;
                        return Align(
                          alignment: Alignment.topCenter,
                          child: CarouselSlider.builder(
                            itemCount: images.length,
                            options: CarouselOptions(
                              enableInfiniteScroll: images.length > 1,
                              height: double.infinity,
                              viewportFraction: 1,
                            ),
                            itemBuilder: (BuildContext context, int index, int pageViewIndex) {
                              final image = images[index];
                              return CustomNetworkImage(
                                image,
                                radius: 0,
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: kScreenMargin),
                sliver: SliverList.list(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      titleAlignment: ListTileTitleAlignment.top,
                      titleTextStyle: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        fontFamily: MyTheme.fontFamily,
                        color: context.colorPalette.black030,
                      ),
                      title: Text(
                        context.translate(textEN: provider.nameEn, textAR: provider.nameAr),
                      ),
                      subtitle: LocationWidget(
                        state: provider.state!,
                        city: provider.city!,
                      ),
                    ),
                    Text(
                      context.translate(
                        textEN: provider.descriptionEn,
                        textAR: provider.descriptionAr,
                      ),
                      style: TextStyle(
                        color: context.colorPalette.greyE6E,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 12, bottom: 10),
                      child: Row(
                        children: [
                          Expanded(
                            child: BaseIconButton(
                              onPressed: () {
                                LauncherService.lunch(
                                  context,
                                  'tel://${context.getDialCode(provider.phoneCountryCode)}${provider.phoneNum}',
                                );
                              },
                              fontWeight: FontWeight.w800,
                              backgroundColor: context.colorPalette.primary,
                              text: context.appLocalization.call,
                              icon: MyIcons.call,
                            ),
                          ),
                          if (provider.vlogImageURL != null) ...[
                            const SizedBox(width: 10),
                            Expanded(
                              child: BaseIconButton(
                                onPressed: () {
                                  context.navigate(
                                    (context) {
                                      return ImageViewer(provider.vlogImageURL!);
                                    },
                                    fullscreenDialog: true,
                                  );
                                },
                                fontWeight: FontWeight.w800,
                                text: context.appLocalization.companyVlog,
                                backgroundColor: context.colorPalette.greyADA,
                                foregroundColor: context.colorPalette.black030,
                                icon: MyIcons.documentDownload,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    BaseHeader(
                      title: Text(context.appLocalization.mapLocation),
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(MyTheme.radiusSecondary),
                      child: SizedBox(
                        height: 90,
                        child: MapBubble(
                          onTap: (position) {
                            LauncherService.openMap(
                              provider.geo!.geoPoint!.latitude,
                              provider.geo!.geoPoint!.longitude,
                            );
                          },
                          controller: MapController(
                            context,
                            lat: provider.geo!.geoPoint!.latitude,
                            lng: provider.geo!.geoPoint!.longitude,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SliverToBoxAdapter(
                child: CustomFutureBuilder(
                  future: _moreProvidersFuture,
                  onComplete: (context, snapshot) {
                    final providers = snapshot.data!.docs;
                    if (providers.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return ListBody(
                      children: [
                        BaseHeader(
                          contentPadding: const EdgeInsetsDirectional.only(start: 15, end: 10, bottom: 10, top: 10),
                          title: Text(context.appLocalization.moreCompanies),
                        ),
                        SizedBox(
                          height: 150,
                          child: ListView.separated(
                            itemCount: providers.length,
                            separatorBuilder: (context, index) => const SizedBox(width: 10),
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: kScreenMargin),
                            itemBuilder: (context, index) {
                              final element = providers[index].data();
                              return ProviderCard(
                                element: element,
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    );
                  },
                  onError: (error) {
                    return AppErrorWidget(
                      error: error,
                      onRetry: () {
                        setState(() {
                          _initMoreProviders();
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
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
    );
  }
}
