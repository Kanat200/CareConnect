import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 500;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(
        child: isSmallScreen
            ? _buildSmallScreenLayout(context)
            : _buildLargeScreenLayout(context, screenWidth),
      ),
    );
  }

  Widget _buildLargeScreenLayout(BuildContext context, double screenWidth) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 45,
            child: _buildPhoneMockup(),
          ),
          const SizedBox(width: 32),
          Expanded(
            flex: 55,
            child: _buildContent(context),
          ),
        ],
      ),
    );
  }

  Widget _buildSmallScreenLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildPhoneMockup(),
            const SizedBox(height: 32),
            _buildContent(context),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoneMockup() {
    return Transform.scale(
      scale: 0.85,
      child: Image.asset(
        'assets/images/Welcome_screen.png',
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 400,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Center(
              child: Icon(
                Icons.phone_android,
                size: 64,
                color: Colors.grey,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
            children: [
              TextSpan(
                text: 'Your ',
                style: TextStyle(color: Color(0xFF000000)),
              ),
              TextSpan(
                text: 'Ultimate Doctor',
                style: TextStyle(color: Color(0xFF0165FC)),
              ),
              TextSpan(
                text: '\nAppointment Booking App',
                style: TextStyle(color: Color(0xFF000000)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Book appointments effortlessly and manage your health journey.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF666666),
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 32),
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/onboarding');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0165FC),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              elevation: 0,
            ),
            child: const Text(
              "Let's Get Started",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/sign-in');
            },
            child: RichText(
              text: const TextSpan(
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
                children: [
                  TextSpan(
                    text: 'Already have an account? ',
                    style: TextStyle(color: Color(0xFF666666)),
                  ),
                  TextSpan(
                    text: 'Sign In',
                    style: TextStyle(
                      color: Color(0xFF0165FC),
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF0165FC),
                      decorationThickness: 1.7,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

