import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_theme.dart';

class ChatBubble extends StatelessWidget {
  final String msg;
  final bool isMe;

  const ChatBubble(
    this.msg, {
    super.key,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: isMe ? TextDirection.rtl : TextDirection.ltr,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        margin: const EdgeInsetsDirectional.only(top: 5),
        decoration: BoxDecoration(
          color: context.colorScheme.primary,
          borderRadius: const BorderRadiusDirectional.only(
            topStart: Radius.zero,
            topEnd: Radius.circular(MyTheme.radiusSecondary),
            bottomStart: Radius.circular(MyTheme.radiusSecondary),
            bottomEnd: Radius.circular(MyTheme.radiusSecondary),
          ),
        ),
        child: Text(
          msg,
          style: TextStyle(
            color: context.colorScheme.onPrimary,
          ),
          textDirection: context.isLTR ? TextDirection.ltr : TextDirection.rtl,
        ),
      ),
    );
  }
}
