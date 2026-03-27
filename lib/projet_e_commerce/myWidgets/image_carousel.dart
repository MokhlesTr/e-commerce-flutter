import 'package:flutter/material.dart';

class ImageCarousel extends StatelessWidget {
  final String img;
  ImageCarousel({super.key, required this.img});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Container(
          height: 150,
          width: 250,
          child: Image.asset(img, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
