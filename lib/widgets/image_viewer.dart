import 'package:flutter/material.dart';

class ImageViewer extends StatelessWidget {
  final String imageURL;

  const ImageViewer(
    this.imageURL, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Image.network(
            imageURL,
            // placeholder: (context, url) => context.loaders.circular(),
            // errorWidget: (context, url, error) => const Center(child: Icon(Icons.error)),
          ),
        ),
      ),
    );
  }
}
