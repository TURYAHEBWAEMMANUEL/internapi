// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../constants.dart';
import '../models/onboard_model.dart';
import '../widgets/page_builder_widget.dart';
import 'login_screen.dart';

class OnboardScreen extends StatefulWidget {
  const OnboardScreen({Key? key}) : super(key: key);

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {
  int currentIndex = 0;
  final PageController _pageController = PageController();

  final List<AllinOnboardModel> onboardSteps = const [
    AllinOnboardModel(
      icon: Icons.restaurant_menu_rounded,
      title: "Prepared by Experts",
      description: "Delight your taste buds with chef-crafted meals cooked to absolute perfection using premium, fresh ingredients.",
    ),
    AllinOnboardModel(
      icon: Icons.delivery_dining_rounded,
      title: "Lightning Fast Delivery",
      description: "No more waiting! Track your warm meal in real-time as our speedy delivery partners bring it straight to your doorstep.",
    ),
    AllinOnboardModel(
      icon: Icons.celebration_rounded,
      title: "Enjoy with Everyone",
      description: "Gather around and share unforgettable food experiences with friends, family, and loved ones anytime, anywhere.",
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Food Express",
          style: TextStyle(
            color: primaryVibrant, 
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 1. Swipable Content Area
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (value) {
                  setState(() {
                    currentIndex = value;
                  });
                },
                itemCount: onboardSteps.length,
                itemBuilder: (context, index) {
                  return PageBuilderWidget(
                    title: onboardSteps[index].title,
                    description: onboardSteps[index].description,
                    icon: onboardSteps[index].icon,
                  );
                },
              ),
            ),

            // 2. Dots Indicator
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  onboardSteps.length,
                  (index) => buildDot(index),
                ),
              ),
            ),

            // 3. Modern Navigation Buttons
            Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, bottom: 32),
              child: SizedBox(
                height: 56,
                child: currentIndex < onboardSteps.length - 1
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Previous Button (Subtle Text Button)
                          TextButton(
                            onPressed: currentIndex == 0
                                ? null
                                : () {
                                    _pageController.previousPage(
                                      duration: kAnimationDuration,
                                      curve: Curves.easeOutCubic,
                                    );
                                  },
                            child: Text(
                              "Previous",
                              style: TextStyle(
                                fontSize: 16, 
                                fontWeight: FontWeight.w600,
                                color: currentIndex == 0 ? Colors.transparent : textMuted,
                              ),
                            ),
                          ),
                          // Next Button (Vibrant Pill Button)
                          ElevatedButton(
                            onPressed: () {
                              _pageController.nextPage(
                                duration: kAnimationDuration,
                                curve: Curves.easeOutCubic,
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryVibrant,
                              foregroundColor: Colors.white,
                              elevation: 4,
                              shadowColor: primaryVibrant.withOpacity(0.4),
                              shape: const StadiumBorder(),
                              padding: const EdgeInsets.symmetric(horizontal: 32),
                            ),
                            child: const Text(
                              "Next",
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      )
                    : SizedBox(
                        width: double.infinity,
                        // Get Started Button
                        // Get Started Button
                        child: ElevatedButton(
                          onPressed: () {
                            // We use pushReplacement so the user cannot press "back" 
                            // to return to the onboarding screen once they enter.
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const LoginScreen()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryVibrant,
                            foregroundColor: Colors.white,
                            elevation: 5,
                            shadowColor: primaryVibrant.withOpacity(0.4),
                            shape: const StadiumBorder(),
                          ),
                          child: const Text(
                            "Get Started",
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDot(int index) {
    return AnimatedContainer(
      duration: kAnimationDuration,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: currentIndex == index ? 24 : 8,
      decoration: BoxDecoration(
        color: currentIndex == index ? primaryVibrant : const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}