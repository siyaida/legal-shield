import 'package:flutter/material.dart';
import 'package:legal_shield/utils/my_images.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            collapsedHeight: 248,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              background: Image.asset(
                MyImages.desert,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
