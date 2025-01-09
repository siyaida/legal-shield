import 'dart:async';
import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_branch_sdk/flutter_branch_sdk.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:legal_shield/providers/app_provider.dart';
import 'package:legal_shield/providers/user_provider.dart';
import 'package:legal_shield/screens/app_nav_bar.dart';
import 'package:legal_shield/screens/intro_screen.dart';
import 'package:legal_shield/screens/registration/login_screen.dart';
import 'package:legal_shield/screens/registration/name_screen.dart';
import 'package:legal_shield/utils/enums.dart';
import 'package:legal_shield/utils/my_theme.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/utils/shared_pref.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'models/user/user_model.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey(debugLabel: "Main Navigator");

@pragma('vm:entry-point')
Future<void> onBackgroundMessage(RemoteMessage message) async {
  final data = message.notification;
  log("ReceivedNotification::\nType::onBackgroundMessage\nTitle:: ${data?.title}\nBody:: ${data?.body}\nData::${message.data}");
}

// before merge

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MySharedPreferences.init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // MySharedPreferences.clearStorage();
  // await FirebaseAuth.instance.signOut();
  // MySharedPreferences.isPassedIntro = false;
  await FlutterBranchSdk.init(enableLogging: false, disableTracking: false);
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  FirebaseMessaging.onBackgroundMessage(onBackgroundMessage);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppProvider()),
        ChangeNotifierProvider(create: (context) => UserProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  UserProvider get _userProvider => context.userProvider;

  Widget _toggleRoute(BuildContext context) {
    // if (kDebugMode) {
    //   return const KhaledScreen(providerId: '');
    // }
    if (_userProvider.isAuthenticated) {
      if (MySharedPreferences.user != null && MySharedPreferences.user?.phone == null) {
        return NameScreen(
          guestRoute: null,
          user: MySharedPreferences.user!,
          isLogin: false,
        );
      }
      return const AppNavBar();
    } else if (MySharedPreferences.passedIntro) {
      return const LoginScreen(guestRoute: null);
    } else {
      return const AppNavBar();
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AppProvider, UserProvider>(
      builder: (context, appProvider, userProvider, child) {
        final isLight = appProvider.appTheme == ThemeEnum.light;
        var seedColorScheme = ColorScheme.fromSeed(
          seedColor: const Color(0xFFBC923F),
          surface: Colors.white,
          brightness: isLight ? Brightness.light : Brightness.dark,
        );
        return MultiProvider(
          providers: [
            StreamProvider<UserModel?>.value(
              key: ValueKey(userProvider.isAuthenticated),
              value: userProvider.isAuthenticated ? userProvider.userDocRef.snapshots().map((event) => event.data()) : null,
              initialData: MySharedPreferences.user,
              lazy: false,
              updateShouldNotify: (initialValue, value) {
                MySharedPreferences.user = value;
                Future.microtask(() {
                  if (value == null || value.blocked) {
                    Fluttertoast.showToast(msg: "Authorization Failed");
                    // ignore: use_build_context_synchronously
                    userProvider.logout(rootNavigatorKey.currentContext!);
                  }
                });
                return true;
              },
            ),
          ],
          child: MaterialApp(
            navigatorKey: rootNavigatorKey,
            builder: EasyLoading.init(),
            debugShowCheckedModeBanner: false,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale(appProvider.appLocale.languageCode),
            theme: MyTheme().materialTheme(context, seedColorScheme),
            // home: _toggleRoute(context),
            home: IntroScreen(),
          ),
        );
      },
    );
  }
}
