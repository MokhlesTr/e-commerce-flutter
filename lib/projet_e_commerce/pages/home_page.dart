import 'package:flutter/material.dart';
import 'package:projet1/projet_e_commerce/const/images.dart';
import 'package:projet1/projet_e_commerce/myWidgets/image_carousel.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        centerTitle: false,
        leading: Row(
          mainAxisSize: MainAxisSize.min,
          children: [const Icon(Icons.menu), const SizedBox(width: 8)],
        ),
        actions: const [Icon(Icons.search), SizedBox(width: 8)],
        backgroundColor: const Color.fromARGB(255, 6, 191, 237),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: MediaQuery.of(context).size.height * 0.3,
              aspectRatio: 16 / 9,
              viewportFraction: 0.8,
              initialPage: 0,
              enableInfiniteScroll: true,
              reverse: false,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 1),
              autoPlayAnimationDuration: Duration(milliseconds: 500),
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: true,
              enlargeFactor: 0.3,
              scrollDirection: Axis.horizontal,
            ),
            items: List.generate(listedesimagesCarrousel.length, (i) {
              return ImageCarousel(img: listedesimagesCarrousel[i]);
            }),
          ),
        ],
      ),
    );
  }
}
