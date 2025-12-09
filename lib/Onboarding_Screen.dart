import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

void main() {
  runApp(const OnboardingApp());
}

class OnboardingApp extends StatelessWidget {
  const OnboardingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Onboarding Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Poppins',
      ),
      debugShowCheckedModeBanner: false,
      home: const OnboardingScreen(),
    );
  }
}

// Data model for each onboarding screen
class OnboardingInfo {
  final String title;
  final String description;
  final String image;

  OnboardingInfo({
    required this.title,
    required this.description,
    required this.image,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  bool _isLastPage = false;

  // List of onboarding content
  final List<OnboardingInfo> _onboardingData = [
    OnboardingInfo(
      title: 'Welcome to MyApp',
      description: 'Discover a new way to manage your tasks and stay organized.',
      image: 'https://placehold.co/400x400/E6E6FA/333333?text=Welcome',
    ),
    OnboardingInfo(
      title: 'Track Your Progress',
      description: 'Monitor your daily achievements and see your progress over time.',
      image: 'https://placehold.co/400x400/ADD8E6/333333?text=Track',
    ),
    OnboardingInfo(
      title: 'Get Started!',
      description: 'You are all set. Start your journey with us and boost your productivity.',
      image: 'https://placehold.co/400x400/90EE90/333333?text=Start',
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
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with a skip button
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () {
                  // Navigate to the home screen when skip is pressed
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                  );
                },
                child: const Text(
                  'Skip',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
            ),
            // PageView for the onboarding screens
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _onboardingData.length,
                onPageChanged: (index) {
                  setState(() {
                    _isLastPage = index == _onboardingData.length - 1;
                  });
                },
                itemBuilder: (context, index) {
                  final item = _onboardingData[index];
                  return OnboardingPage(
                    title: item.title,
                    description: item.description,
                    image: item.image,
                  );
                },
              ),
            ),
            // Bottom section with indicator and buttons
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
              child: _isLastPage
                  ? // Show "Get Started" button on the last page
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                ),
                child: const Text(
                  'Get Started',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              )
                  : // Show indicator and next button on other pages
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // SmoothPageIndicator(
                  //   controller: _pageController,
                  //   count: _onboardingData.length,
                  //   effect: const ExpandingDotsEffect(
                  //     activeDotColor: Colors.blueAccent,
                  //     dotColor: Colors.grey,
                  //     dotHeight: 10,
                  //     dotWidth: 10,
                  //   ),
                  // ),
                  FloatingActionButton(
                    onPressed: () {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeIn,
                      );
                    },
                    backgroundColor: Colors.blueAccent,
                    child: const Icon(Icons.arrow_forward, color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SmoothPageIndicator {
}

class ExpandingDotsEffect {
  const ExpandingDotsEffect({required MaterialColor dotColor, required MaterialAccentColor activeDotColor, required int dotHeight, required int dotWidth});
}

// Widget for a single onboarding page
class OnboardingPage extends StatefulWidget {
  final String title;
  final String description;
  final String image;

  const OnboardingPage({
    super.key,
    required this.title,
    required this.description,
    required this.image,
  });

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Image for the onboarding screen
          Image.network(
            widget.image,
            height: 300,
            errorBuilder: (context, error, stackTrace) =>
            const Icon(Icons.image, size: 300, color: Colors.grey),
          ),
          const SizedBox(height: 48),
          // Title text
          Text(
            widget.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          // Description text
          Text(
            widget.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

// A placeholder home screen to navigate to after onboarding
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.blueAccent,
      ),
      body: const Center(
        child: Text(
          'Welcome to the Home Screen!',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
