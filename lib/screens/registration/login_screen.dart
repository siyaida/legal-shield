import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/controllers/phone_controller.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_images.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/widgets/phone_field.dart';
import 'package:legal_shield/widgets/skip_button.dart';
import 'package:legal_shield/widgets/stretch_button.dart';

import '../../models/user/user_model.dart';
import '../../network/api_service.dart';
import '../app_nav_bar.dart';

class LoginScreen extends StatefulWidget {
  final String? guestRoute;
  final bool showGuestButton;

  const LoginScreen({
    super.key,
    required this.guestRoute,
    this.showGuestButton = true,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late PhoneController _phoneController;
  final _formKey = GlobalKey<FormState>();

  Future<void> _signInAnonymously(BuildContext context) async {
    ApiService.fetch(
      context,
      callBack: () async {
        await FirebaseAuth.instance.signInAnonymously();
        if (context.mounted) {
          context.pushAndRemoveUntil((context) {
            return const AppNavBar();
          });
        }
      },
    );
  }

  void _signInWithPhoneNum(BuildContext context) {
    final user = UserModel();
    if (_formKey.currentState!.validate()) {
      user.phoneCountryCode = _phoneController.countryCode;
      user.phone = _phoneController.phoneNum!;
      context.userProvider.sendPinCode(
        context,
        user: user,
        guestRoute: widget.guestRoute,
        isLogin: true,
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _phoneController = PhoneController(context);
  }

  @override
  void dispose() {
    super.dispose();
    _phoneController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: widget.showGuestButton
            ? [
                SkipButton(
                  onPressed: () {
                    _signInAnonymously(context);
                  },
                ),
              ]
            : null,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(kScreenMargin),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                MyImages.logo,
                height: 35,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30, bottom: 73),
                child: Image.asset(MyImages.intro1),
              ),
              Text(
                context.appLocalization.startNow,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              Text(
                context.appLocalization.startNowLabel(context.appLocalization.appName),
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                  color: context.colorPalette.black030,
                ),
              ),
              const SizedBox(height: 20),
              PhoneField(
                controller: _phoneController,
              ),
              StretchedButton(
                margin: const EdgeInsets.only(top: 40),
                onPressed: () {
                  _signInWithPhoneNum(context);
                },
                child: Text(context.appLocalization.startNow),
              ),
              if (widget.showGuestButton)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      context.appLocalization.orYouCan,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    MaterialButton(
                      onPressed: () {
                        _signInAnonymously(context);
                      },
                      padding: const EdgeInsetsDirectional.only(start: 4),
                      child: Text(
                        context.appLocalization.browseAsGuest,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: context.colorPalette.primary,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
