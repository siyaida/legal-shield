import 'package:flutter/material.dart';
import 'package:legal_shield/models/intro_model.dart';
import 'package:legal_shield/screens/registration/login_screen.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/shared_pref.dart';
import 'package:legal_shield/widgets/custom_smoth_indicator.dart';
import 'package:legal_shield/widgets/stretch_button.dart';

import '../utils/my_images.dart';
import '../widgets/skip_button.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  late List<IntroModel> _content;
  int _currenctIndex = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _content = [
      IntroModel(
        image: MyImages.intro1,
        title: context.appLocalization.intro1Title,
        body: context.appLocalization.intro1Body,
      ),
      IntroModel(
        image: MyImages.intro2,
        title: context.appLocalization.intro2Title,
        body: context.appLocalization.intro2Body,
      ),
      IntroModel(
        image: MyImages.intro3,
        title: context.appLocalization.intro3Title,
        body: context.appLocalization.intro3Body,
      ),
      IntroModel(
        image: MyImages.intro4,
        title: context.appLocalization.intro4Title,
        body: context.appLocalization.intro4Body,
      ),
      IntroModel(
        image: MyImages.intro5,
        title: context.appLocalization.intro5Title,
        body: context.appLocalization.intro5Body,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          SkipButton(
            onPressed: () {
              MySharedPreferences.passedIntro = true;
              context.pushAndRemoveUntil((context) {
                return const LoginScreen(
                  guestRoute: null,
                );
              });
            },
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: StretchedButton(
          child: Text(context.appLocalization.login),
          onPressed: () {
            MySharedPreferences.passedIntro = true;
            context.navigate((context) {
              return const LoginScreen(
                guestRoute: null,
              );
            });
          },
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            MyImages.logo,
            height: 35,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 50, bottom: 40),
            child: Image.asset(
              _content[_currenctIndex].image!,
              height: 260,
            ),
          ),
          CustomSmoothIndicator(
            count: _content.length,
            index: _currenctIndex,
          ),
          const SizedBox(height: 44),
          Expanded(
            child: PageView.builder(
              itemCount: _content.length,
              onPageChanged: (index) {
                setState(() {
                  _currenctIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final element = _content[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: kScreenMargin),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          element.title!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          element.body!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
