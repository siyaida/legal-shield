import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

import '../utils/enums.dart';
import 'base_editor.dart';

class ChatEditor extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback? onPressed;

  const ChatEditor({
    super.key,
    required this.controller,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(5, 8, 13, bottomPadding + 10),
      child: Row(
        children: [
          Expanded(
            child: BaseEditor(
              controller: controller,
              keyboardType: TextInputType.multiline,
              maxLines: null,
              padding: const EdgeInsetsDirectional.only(end: 10),
              hintText: context.appLocalization.aiHint,
              // onTapOutside: (value) {},
            ),
          ),
          IconButton.filled(
            onPressed: onPressed,
            style: IconButton.styleFrom(
              backgroundColor: context.colorPalette.primary,
            ),
            icon: Transform.flip(
              flipX: context.languageCode == LanguageEnum.arabic,
              child: const CustomSvg(MyIcons.send),
            ),
          ),
        ],
      ),
    );
  }
}
