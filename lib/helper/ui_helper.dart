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
    print("duration::: $duration");
    final endTime = createdAt.add(const Duration(days: duration));
    return endTime;
  }
}
