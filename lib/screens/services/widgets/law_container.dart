import 'package:flutter/material.dart';
import 'package:legal_shield/models/policy/policy_model.dart';
import 'package:legal_shield/screens/policy_screen.dart';
import 'package:legal_shield/utils/base_extensions.dart';

class LawContainer extends StatelessWidget {
  final PolicyModel policy;

  const LawContainer({
    super.key,
    required this.policy,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.navigate((context) {
          return PolicyScreen(
            id: '0',
            policy: policy,
          );
        });
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: context.colorPalette.white.withValues(alpha: 0.40),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          policy.title,
          style: DefaultTextStyle.of(context).style.copyWith(
                color: context.colorPalette.white,
              ),
        ),
      ),
    );
  }
}
