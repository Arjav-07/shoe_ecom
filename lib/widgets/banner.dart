import 'dart:async';
import 'package:flutter/material.dart';

class BannerModel {
  final String imagePath;
  final String title;
  final String discount;
  final String subtitle;
  final Color backgroundColor;

  BannerModel({
    required this.imagePath,
    required this.title,
    required this.discount,
    required this.subtitle,
    required this.backgroundColor,
  });
}

class MyBanner extends StatefulWidget {
  const MyBanner({super.key});

  @override
  State<MyBanner> createState() => _MyBanner();
}

class _MyBanner extends State<MyBanner> {
  final List<BannerModel> _bannerData = [
    BannerModel(
      imagePath: "assets/images/girl.png", 
      title: "NEW COLLECTIONS",
      discount: "20",
      subtitle: "OFF",
      backgroundColor: const Color(0xFFE3E3E3), 
    ),
    BannerModel(
      imagePath: "assets/images/girl1.png", 
      title: "WINTER SALE",
      discount: "50",
      subtitle: "OFF",
      backgroundColor: const Color(0xFFD4E5F4),
    ),
    BannerModel(
      imagePath: "assets/images/girl3.png",
      title: "FLASH DEAL",
      discount: "35",
      subtitle: "OFF",
      backgroundColor: const Color(0xFFF4E3D4),
    ),
  ];

  late final PageController _pageController;
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentPage);
    _startAutoScroll();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_currentPage < _bannerData.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SizedBox(
      height: size.height * 0.23,
      width: size.width,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _bannerData.length,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemBuilder: (context, index) {
              return _SingleBanner(banner: _bannerData[index]);
            },
          ),
          Positioned(
            bottom: 10.0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_bannerData.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4.0),
                  height: 8.0,
                  width: _currentPage == index ? 24.0 : 8.0,
                  decoration: BoxDecoration(
                    color: _currentPage == index ? Colors.white : Colors.white54,
                    borderRadius: BorderRadius.circular(12),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class _SingleBanner extends StatelessWidget {
  final BannerModel banner;
  const _SingleBanner({required this.banner});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      color: banner.backgroundColor,
      child: Padding(
        padding: const EdgeInsets.only(left: 27),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  banner.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: -2,
                    color: Colors.black87,
                  ),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      banner.discount,
                      style: const TextStyle(
                        fontSize: 40,
                        height: 1,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -3,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Column(
                        children: [
                          const Text(
                            "%",
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              color: Colors.black,
                            ),
                          ),
                          Text(
                            banner.subtitle,
                            style: const TextStyle(
                              fontSize: 10,
                              letterSpacing: -1.5,
                              fontWeight: FontWeight.bold,
                              height: 0.6,
                              color: Colors.black,
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 8),
                MaterialButton(
                  onPressed: () {},
                  color: Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4)),
                  child: const Text(
                    "SHOP NOW",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600
                    ),
                  ),
                )
              ],
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Image.asset(
                banner.imagePath,
                height: size.height * 0.19,
                errorBuilder: (context, error, stackTrace) {
                  return SizedBox(
                    height: size.height * 0.19,
                    child: const Center(child: Icon(Icons.image_not_supported, color: Colors.black26))
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}