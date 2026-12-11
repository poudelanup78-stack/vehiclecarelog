import 'package:flutter/material.dart';
import '../theme.dart';
import 'onboarding_screen.dart';
import 'sign_in_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: teal,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const Spacer(flex: 3),
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: const Icon(Icons.build_rounded, size: 48, color: teal),
              ),
              const SizedBox(height: 28),
              const Text('Vehicle Care Log',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              const Text('Never miss a service again',
                  style: TextStyle(color: Colors.white70, fontSize: 17)),
              const Spacer(flex: 4),
              FilledButton(
                style: FilledButton.styleFrom(
                    backgroundColor: Colors.white, foregroundColor: teal),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const OnboardingScreen())),
                child: const Text('Get started'),
              ),
              const SizedBox(height: 8),
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.white),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SignInScreen())),
                child: const Text('I already have an account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
