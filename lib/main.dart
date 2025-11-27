import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/verify_email_screen.dart';
import 'screens/location_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (e) {
    print('Firebase initialization error: $e');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CareConnect',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        textTheme: GoogleFonts.robotoTextTheme(),
      ),
      home: const SplashScreen(),
      routes: {
        '/welcome': (context) => const WelcomeScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/sign-in': (context) => const SignInScreen(),
        '/sign-up': (context) => const SignUpScreen(),
        '/forgot-password': (context) => const ForgotPasswordPlaceholder(),
        '/verify-email': (context) {
          final email = ModalRoute.of(context)!.settings.arguments as String?;
          return VerifyEmailScreen(email: email ?? 'example@email.com');
        },
        '/new-password': (context) => const NewPasswordPlaceholder(),
        '/location': (context) => const LocationScreen(),
        '/home': (context) => const HomePlaceholder(),
      },
    );
  }
}

class ForgotPasswordPlaceholder extends StatelessWidget {
  const ForgotPasswordPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    print('Переход на Forgot Password Screen');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forgot Password Screen'),
      ),
      body: const Center(
        child: Text('Forgot Password Screen'),
      ),
    );
  }
}

class NewPasswordPlaceholder extends StatelessWidget {
  const NewPasswordPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    print('Переход на New Password Screen');
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Password Screen'),
      ),
      body: const Center(
        child: Text('New Password Screen'),
      ),
    );
  }
}

class HomePlaceholder extends StatelessWidget {
  const HomePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    print('Переход на Home Screen');
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
      ),
      body: const Center(
        child: Text('Home Screen'),
      ),
    );
  }
}

