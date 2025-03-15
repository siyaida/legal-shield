import 'package:flutter/material.dart';
import 'package:legal_shield/models/provider/provider_model.dart';
import 'package:legal_shield/screens/provider/provider_details_screen.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_theme.dart';
import 'package:legal_shield/widgets/location_widget.dart';

import '../helper/ui_helper.dart';
import '../utils/enums.dart';
import 'custom_network_image.dart';

class ProviderCard extends StatelessWidget {
  final ProviderModel element;
  final bool big;

  const ProviderCard({
    super.key,
    required this.element,
    this.big = false,
  });

  @override
  Widget build(BuildContext context) {
    String? typeLabel;
    if (element.type != null) {
      final type = ProviderType.values.firstWhere((e) => e.value == element.type);
      typeLabel = UiHelper.getProviderTypeLabel(context, type);
    }
    return GestureDetector(
      onTap: () {
        context.navigate((context) {
          return ProviderDetailsScreen(
            provider: element,
          );
        });
      },
      child: Container(
        width: 170,
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: context.colorPalette.grey7E7,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomNetworkImage(
              element.thumbnail,
              height: big ? 105 : 81,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 4),
              alignment: AlignmentDirectional.bottomEnd,
              child: typeLabel != null
                  ? Chip(
                      label: Text(typeLabel),
                      side: BorderSide.none,
                      backgroundColor: context.colorPalette.primary,
                      labelStyle: TextStyle(
                        color: context.colorPalette.white,
                        fontFamily: MyTheme.fontFamily,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    )
                  : null,
            ),
            Text(
              context.translate(
                textEN: element.nameEn,
                textAR: element.nameAr,
              ),
              style: TextStyle(
                color: context.colorPalette.secondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (big)
              LocationWidget(
                state: element.state!,
                city: element.city!,
              ),
            Text(
              context.translate(textEN: element.descriptionEn, textAR: element.descriptionAr),
              style: TextStyle(
                color: context.colorPalette.greyE6E,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
