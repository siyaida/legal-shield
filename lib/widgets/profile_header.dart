import 'package:flutter/material.dart';
import 'package:legal_shield/helper/sub_date_extension.dart';
import 'package:legal_shield/screens/registration/login_screen.dart';
import 'package:legal_shield/screens/subscription/widgets/no_subscription_container.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/widgets/stretch_button.dart';
import 'package:legal_shield/widgets/user_selector.dart';

import '../screens/home/widgets/subscription_button.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  bool get _isAm {
    TimeOfDay now = TimeOfDay.now();
    if (now.period == DayPeriod.am) {
      return true;
    } else {
      return false;
    }
  }

  Widget _buildWelcome(
    BuildContext context, {
    required String name,
    required String body,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          style: context.textTheme.bodyLarge,
          TextSpan(
            children: [
              TextSpan(text: context.appLocalization.welcome),
              const TextSpan(text: " , "),
              TextSpan(
                text: name,
                style: context.textTheme.bodyLarge!.copyWith(
                  color: context.colorScheme.primary,
                ),
              ),
              const TextSpan(text: "👋"),
            ],
          ),
        ),
        const SizedBox(height: 9),
        Text(body)
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
    );
    return UserSelector(
      builder: (context, user) {
        final exist = user != null;
        final hasSub = exist && user.subscriptionDate != null;
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: context.colorPalette.gold6EE,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.appLocalization.welcome,
                          style: style,
                        ),
                        Text(
                          "${user?.displayName ?? context.appLocalization.ourGuest} 👋",
                          style: style.copyWith(
                            color: context.colorPalette.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 130,
                    height: 40,
                    child: Builder(
                      builder: (context) {
                        if (exist) {
                          return StretchedButton(
                            onPressed: () {
                              context.userProvider.logout(context);
                            },
                            child: Text(context.appLocalization.logout),
                          );
                        } else {
                          return StretchedButton(
                            onPressed: () {
                              context.navigate((context) {
                                return const LoginScreen(guestRoute: null);
                              });
                            },
                            backgroundColor: context.colorPalette.primary,
                            child: Text(context.appLocalization.login),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            if (hasSub)
              SubscriptionButton(
                icon: MyIcons.tickCircle,
                label: context.appLocalization
                    .subscriptionActiveUntil(user.subscriptionDate!.formatSub),
              )
            else
              const NoSubscriptionContainer(),
          ],
        );
      },
    );
  }
}
