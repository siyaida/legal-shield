import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_theme.dart';

class HajAndOmraRituals extends StatefulWidget {
  const HajAndOmraRituals({super.key});

  @override
  State<HajAndOmraRituals> createState() => _HajAndOmraRitualsState();
}

class _HajAndOmraRitualsState extends State<HajAndOmraRituals> {
  var _isHaj = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.appLocalization.hajAndOmraRituals),
      ),
      body: Column(
        children: [
          Center(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.colorPalette.grey8E8,
                borderRadius: BorderRadius.circular(10),
              ),
              child: ToggleButtons(
                constraints: const BoxConstraints(
                  minWidth: 200,
                  minHeight: 48.0,
                ),
                isSelected: [_isHaj, !_isHaj],
                fillColor: context.colorPalette.primary,
                selectedColor: context.colorPalette.white,
                color: context.colorPalette.secondary,
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  fontFamily: MyTheme.fontFamily,
                ),
                borderRadius: BorderRadius.circular(10),
                onPressed: (value) {
                  setState(() {
                    _isHaj = value == 0;
                  });
                },
                children: [
                  Text(
                    context.appLocalization.hajRituals,
                  ),
                  Text(
                    context.appLocalization.omraRituals,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              children: [],
            ),
          ),
        ],
      ),
    );
  }
}
