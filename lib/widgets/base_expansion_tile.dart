import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';

class BaseExpansionTile extends StatefulWidget {
  final String title;
  final Widget child;
  final double startValue;
  final Function(bool)? onExpansionChanged;
  final EdgeInsetsGeometry contentPadding;

  const BaseExpansionTile({
    super.key,
    required this.child,
    required this.title,
    this.startValue = 0,
    this.onExpansionChanged,
    this.contentPadding = EdgeInsets.zero,
  });

  @override
  State<BaseExpansionTile> createState() => _BaseExpansionTileState();
}

class _BaseExpansionTileState extends State<BaseExpansionTile> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  void toggleExpansion() {
    _controller.value == 1 ? _controller.reverse() : _controller.forward();
  }

  bool get _fullyExpanded => _controller.value == 1;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    )..addListener(() {
        setState(() {});
      });
    _controller.value = widget.startValue;
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.fastOutSlowIn,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Column(
        children: [
          Theme(
            data: Theme.of(context).copyWith(
              dividerColor: Colors.transparent,
            ),
            child: ExpansionTile(
              initiallyExpanded: widget.startValue == 1,
              onExpansionChanged: (value) {
                toggleExpansion();
                if (widget.onExpansionChanged != null) {
                  widget.onExpansionChanged!(value);
                }
              },
              tilePadding: const EdgeInsets.symmetric(horizontal: 20),
              leading: null,
              title: Text(
                widget.title,
                style: context.textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  color: _fullyExpanded ? context.colorScheme.primary : null,
                ),
              ),
              trailing: RotationTransition(
                turns: Tween(begin: 0.0, end: context.isRTL ? -0.5 : 0.5).animate(_controller),
                child: const Icon(Icons.keyboard_arrow_up_outlined),
              ),
              collapsedBackgroundColor: context.colorPalette.grey8E8,
              backgroundColor: context.colorPalette.grey8E8,
            ),
          ),
          SizeTransition(
            axisAlignment: 1.0,
            sizeFactor: _animation,
            child: Container(
              width: double.infinity,
              padding: widget.contentPadding,
              decoration: BoxDecoration(
                color: context.colorPalette.grey8E8,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(10),
                ),
              ),
              child: widget.child,
            ),
          ),
        ],
      ),
    );
  }
}
