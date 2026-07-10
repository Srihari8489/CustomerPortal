import 'dart:async';
import 'package:customerportal/app/dashboard.dart';
import 'package:flutter/material.dart';

class StackCarousel extends StatefulWidget {
  const StackCarousel({super.key});

  @override
  State<StackCarousel> createState() => _StackCarouselState();
}

class _StackCarouselState extends State<StackCarousel> {
  int currentIndex = 2;
  Timer? _timer;

  final List<String> images = [
    'assets/images/slide1.png',
    'assets/images/slide2.png',
    'assets/images/slide3.png',
    'assets/images/slide4.png',
    'assets/images/slide5.png',
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 3), (_) => _next());
  }

  void _next() {
    setState(() {
      currentIndex = (currentIndex + 1) % images.length;
    });
  }

  void _previous() {
    setState(() {
      currentIndex = (currentIndex - 1 + images.length) % images.length;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final leftBack = (currentIndex - 2 + images.length) % images.length;
    final leftMid = (currentIndex - 1 + images.length) % images.length;
    final rightMid = (currentIndex + 1) % images.length;
    final rightBack = (currentIndex + 2) % images.length;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragEnd: (d) {
        if (d.primaryVelocity == null) return;
        d.primaryVelocity! < 0 ? _next() : _previous();
        _startAutoScroll();
      },
      child: LayoutBuilder(
        builder: (_, c) {
          final w = c.maxWidth;

          final backW = w * 0.32;
          final backH = w * 0.20;
          final midW = w * 0.38;
          final midH = w * 0.28;
          final centerW = w * 0.42;
          final centerH = w * 0.30;
          final midOffset = w * 0.10;

          final double arrowGap = 0; // 👈 increase this value

          return SizedBox(
            height: centerH,
            width: double.infinity,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                /// BACK IMAGES
                Positioned(left: 0, child: _item(leftBack, backW, backH, 0.35)),
                Positioned(
                  right: 0,
                  child: _item(rightBack, backW, backH, 0.35),
                ),

                /// MID IMAGES
                Positioned(
                  left: midOffset,
                  child: _item(leftMid, midW, midH, 0.8),
                ),
                Positioned(
                  right: midOffset,
                  child: _item(rightMid, midW, midH, 0.8),
                ),

                /// CENTER IMAGE
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DashboardUi(initialIndex: 2),
                      ),
                    );
                  },
                  child: AnimatedScale(
                    duration: const Duration(milliseconds: 500),
                    scale: 1.08,
                    child: Image.asset(
                      images[currentIndex],
                      width: centerW + 50,
                      height: centerH,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),

                /// LEFT ARROW
                Positioned(
                  left: arrowGap,
                  child: _arrow(
                    icon: Icons.arrow_back_ios_new,
                    onTap: () {
                      _previous();
                      _startAutoScroll();
                    },
                  ),
                ),

                /// RIGHT ARROW
                Positioned(
                  right: arrowGap,
                  child: _arrow(
                    icon: Icons.arrow_forward_ios,
                    onTap: () {
                      _next();
                      _startAutoScroll();
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// ARROW BUTTON
  Widget _arrow({required IconData icon, required VoidCallback onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.4),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: Colors.white),
        ),
      ),
    );
  }

  Widget _item(int index, double w, double h, double opacity) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 400),
      opacity: opacity,
      child: Image.asset(images[index], width: w, height: h, fit: BoxFit.fill),
    );
  }
}
