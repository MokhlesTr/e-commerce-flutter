import 'package:flutter/material.dart';

class ImageCarousel extends StatelessWidget {
  final String img;
  ImageCarousel({super.key, required this.img});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(1),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
            image: DecorationImage(image: AssetImage(img), fit: BoxFit.cover),
          ),
          height: 180,
          width: 500,
        ),
      ),
    );
  }
}
