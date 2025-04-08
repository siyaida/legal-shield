import 'package:flutter/material.dart';
import 'package:legal_shield/alerts/loading/app_loading_indicators.dart';
import 'package:legal_shield/models/countries_model.dart';
import 'package:legal_shield/providers/app_provider.dart';
import 'package:legal_shield/utils/app_constants.dart';
import 'package:legal_shield/utils/app_routes.dart';
import 'package:legal_shield/utils/color_palette.dart';
import 'package:legal_shield/utils/countries.dart';
import 'package:legal_shield/utils/enums.dart';

import '../l10n/app_localizations.dart';

extension LanguageExtension on BuildContext {
  AppLocalizations get appLocalization => AppLocalizations.of(this)!;

  String get languageCode => Localizations.localeOf(this).languageCode;

  bool get isLTR => Localizations.localeOf(this).languageCode == LanguageEnum.english;
  bool get isRTL => Localizations.localeOf(this).languageCode == LanguageEnum.arabic;

  String translate({
    required String? textEN,
    required String? textAR,
  }) {
    return (isLTR ? textEN : textAR) ?? "";
  }
}

extension AppLoadingIncidatorExtension on BuildContext {
  AppLoadingIndicator get loaders => AppLoadingIndicator.of(this);
}

extension ThemeExtension on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorPalette get colorPalette => ColorPalette.of(this);
}

extension MediaQueryExtension on BuildContext {
  Size get mediaQuery => MediaQuery.sizeOf(this);
}

extension CommonExtensions on BuildContext {
  void unFocusKeyboard() => FocusManager.instance.primaryFocus?.unfocus();
  double get systemButtonHeight => Theme.of(this).buttonTheme.height;
  String? get countryCode => AppProvider.countryCode;
  String getDialCode(String code) => kCountries
      .singleWhere((element) => element.code == code,
          orElse: () => CountryModel(code: kFallBackCountryCode))
      .dialCode!;
  String get currency => isLTR ? 'JD' : 'د.أ';
  String getToken(String code, String phone) => "legal-shield-$code-$phone";

  Future<T?> navigate<T>(
    Widget Function(BuildContext context) builder, {
    bool fullscreenDialog = false,
    String? name,
  }) {
    return Navigator.push<T?>(
      this,
      MaterialPageRoute(
        builder: builder,
        fullscreenDialog: fullscreenDialog,
        settings: RouteSettings(
          name: name,
        ),
      ),
    ).then((value) => value);
  }
}

extension NavigatorExtension on BuildContext {
  Future<dynamic> push(Widget screen) async {
    final routeName = AppRoutes.names[screen.runtimeType];
    final value = await Navigator.push(
      this,
      MaterialPageRoute(
        builder: (context) {
          return screen;
        },
        settings: RouteSettings(name: routeName),
      ),
    );
    return value;
  }

  void pushReplacement(
    Widget screen, {
    Function(dynamic value)? then,
  }) async {
    final routeName = AppRoutes.names[screen.runtimeType];
    final value = await Navigator.pushReplacement(
      this,
      MaterialPageRoute(
        builder: (context) {
          return screen;
        },
        settings: RouteSettings(name: routeName),
      ),
    );
    if (then != null) {
      then(value);
    }
  }

  Future<void> pushAndRemoveUntil(Widget Function(BuildContext context) builder) async {
    // final routeName = AppRoutes.names[screen.runtimeType];
    Navigator.pushAndRemoveUntil(
      this,
      MaterialPageRoute(
        builder: builder,
        // settings: RouteSettings(name: routeName),
      ),
      (route) => false,
    );
  }

  void pop([value]) => Navigator.pop(this, value);
}
