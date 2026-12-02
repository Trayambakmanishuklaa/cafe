import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/core/storage/storage_service.dart';
import '../../../app/routes/app_routes.dart';

class OnboardingSlide {
  final String title;
  final String subtitle;
  final String imageUrl;

  const OnboardingSlide({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });
}

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingSlide> _slides = const [
    OnboardingSlide(
      title: 'choose your\nfavorite coffee',
      subtitle: 'Handcrafted espresso, cappuccino & artisan brews made freshly for you.',
      imageUrl: 'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?auto=format&fit=crop&w=800&q=80',
    ),
    OnboardingSlide(
      title: 'taste fresh\nbuns & burgers',
      subtitle: 'Hot maska buns, crispy burgers & delicious cafe snacks prepared with love.',
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=800&q=80',
    ),
    OnboardingSlide(
      title: 'experience\nartisan cafe vibes',
      subtitle: 'Reserve your seats, earn passport loyalty stamps & share video reviews.',
      imageUrl: 'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?auto=format&fit=crop&w=800&q=80',
    ),
  ];

  Future<void> _finishOnboarding() async {
    final storage = Get.find<StorageService>();
    await storage.setOnboardingCompleted();
    Get.offAllNamed(AppRoutes.LOGIN);
  }

  void _onNext() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const darkBgColor = Color(0xFF231812);
    const goldTextColor = Color(0xFFE5C890);
    const subtitleColor = Color(0xFFC4B29E);

    return Scaffold(
      backgroundColor: darkBgColor,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Top PageView with Cafe Image Cards
                Expanded(
                  flex: 6,
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        _currentPage = index;
                      });
                    },
                    itemCount: _slides.length,
                    itemBuilder: (context, index) {
                      final slide = _slides[index];
                      return Container(
                        margin: const EdgeInsets.fromLTRB(20, 16, 20, 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(100),
                              blurRadius: 16,
                              offset: const Offset(0, 8),
                            ),
                          ],
                          image: DecorationImage(
                            image: NetworkImage(slide.imageUrl),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Bottom Content Container
                Expanded(
                  flex: 5,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                    decoration: const BoxDecoration(
                      color: darkBgColor,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Title & Subtitle
                        Column(
                          children: [
                            const SizedBox(height: 10),
                            Text(
                              _slides[_currentPage].title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: goldTextColor,
                                height: 1.25,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                _slides[_currentPage].subtitle,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: subtitleColor,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),

                        // Indicators & Next Button
                        Column(
                          children: [
                            // Page Indicator Dots
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(_slides.length, (index) {
                                final isSelected = _currentPage == index;
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  margin: const EdgeInsets.symmetric(horizontal: 4),
                                  height: 6,
                                  width: isSelected ? 32 : 10,
                                  decoration: BoxDecoration(
                                    color: isSelected ? goldTextColor : Colors.white.withAlpha(60),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                );
                              }),
                            ),
                            const SizedBox(height: 24),

                            // Next / Get Started Button
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: goldTextColor,
                                foregroundColor: darkBgColor,
                                minimumSize: const Size.fromHeight(56),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(28),
                                ),
                                elevation: 6,
                              ),
                              onPressed: _onNext,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _currentPage == _slides.length - 1 ? 'GET STARTED' : 'NEXT',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.2,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: const BoxDecoration(
                                      color: darkBgColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 16,
                                      color: goldTextColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Top Right Skip Button
            Positioned(
              top: 16,
              right: 24,
              child: TextButton(
                onPressed: _finishOnboarding,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white.withAlpha(200),
                  backgroundColor: Colors.black.withAlpha(100),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
