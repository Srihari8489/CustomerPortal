import 'dart:async';
import 'package:flutter/material.dart';

class StackedCarousel extends StatefulWidget {
  const StackedCarousel({super.key});

  @override
  State<StackedCarousel> createState() => _StackedCarouselState();
}

class _StackedCarouselState extends State<StackedCarousel> {
  final PageController _controller = PageController(
    viewportFraction: 0.7,
    initialPage: 2, // 🔥 start from 3rd image
  );

  final List<String> images = [
    'assets/images/slide1.png',
    'assets/images/slide2.png',
    'assets/images/slide3.png',
    'assets/images/slide4.png',
    'assets/images/slide5.png',
  ];

  int _currentIndex = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _currentIndex = 2; // 🔥 sync with initialPage

    /// 🔁 Auto scroll
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_controller.hasClients) {
        _currentIndex++;
        _controller.animateToPage(
          _currentIndex,
          duration: const Duration(milliseconds: 400),
          curve: Curves.bounceOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: PageView.builder(
        controller: _controller,
        itemBuilder: (context, index) {
          final realIndex = index % images.length;

          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              double value = 1.0;

              if (_controller.position.haveDimensions) {
                value = (_controller.page! - index);
                value = (1 - (value.abs() * 0.65)).clamp(0.9, 2.0);
              }

              return Center(
                child: Transform.scale(scale: value, child: child),
              );
            },
            child: _CarouselCard(image: images[realIndex]),
          );
        },
      ),
    );
  }
}

class _CarouselCard extends StatelessWidget {
  final String image;

  const _CarouselCard({required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300, // 👈 increase width
      height: 150, // 👈 increase height
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.contain),
      ),
    );
  }
}
