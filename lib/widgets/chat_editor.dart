import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:legal_shield/utils/base_extensions.dart';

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
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(5, 8, 13, bottomPadding),
      decoration: BoxDecoration(
        color: context.colorScheme.surfaceContainer,
      ),
      child: Row(
        children: [
          Expanded(
            child: BaseEditor(
              controller: controller,
              keyboardType: TextInputType.multiline,
              maxLines: null,
              padding: const EdgeInsetsDirectional.only(end: 10),
              hintText: "Hint",
              // onTapOutside: (value) {},
            ),
          ),
          IconButton.filled(
            onPressed: onPressed,
            icon: Transform.flip(
              flipX: context.languageCode == LanguageEnum.arabic,
              child: const Icon(FontAwesomeIcons.paperPlaneTop),
            ),
          ),
        ],
      ),
    );
  }
}
