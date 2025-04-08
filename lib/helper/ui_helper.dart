import 'package:flutter/cupertino.dart';
import 'package:legal_shield/utils/base_extensions.dart';

import '../utils/enums.dart';
import '../utils/shared_pref.dart';

class UiHelper {
  static String getFlag(String code) => 'assets/flags/${code.toLowerCase()}.svg';

  static String translate({
    required String? textEN,
    required String? textAR,
    String? textUr,
    String? textFr,
    String? textTr,
    String? textFa,
  }) {
    final language = MySharedPreferences.language;
    switch (language) {
      case LanguageEnum.english:
        return textEN ?? '';
      case LanguageEnum.urdu:
        return textUr ?? '';
      case LanguageEnum.french:
        return textFr ?? '';
      case LanguageEnum.turkish:
        return textTr ?? '';
      case LanguageEnum.persian:
        return textFa ?? '';
      default:
        return textAR ?? '';
    }
  }

  static DateTime getSubEndTime(String date) {
    final createdAt = DateTime.parse(date);
    const duration = 30;
    final endTime = createdAt.add(const Duration(days: duration));
    return endTime;
  }

  static String getProviderTypeLabel(BuildContext context, ProviderType type) {
    switch (type) {
      case ProviderType.tourism:
        return context.appLocalization.tourism;
      case ProviderType.haj:
        return context.appLocalization.haj;
      case ProviderType.omra:
        return context.appLocalization.omra;
      default:
        return context.appLocalization.hajAndOmra;
    }
  }
}
