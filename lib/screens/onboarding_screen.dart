import 'package:flutter/material.dart';
import '../theme.dart';
import 'sign_in_screen.dart';

class _Page {
  final IconData icon;
  final String title;
  final String body;
  const _Page(this.icon, this.title, this.body);
}

const _pages = [
  _Page(Icons.build_rounded, 'Keep every service on record',
      'Log service dates, odometer readings and costs for each bike, scooter or car.'),
  _Page(Icons.local_gas_station_rounded, 'Track fuel and monthly spending',
      'Record each fill-up and see your fuel and service costs in one summary.'),
  _Page(Icons.notifications_active_rounded, 'Get reminded before it is due',
      'Receive alerts for your next service, bluebook renewal and insurance expiry.'),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _index = 0;

  bool get _isLast => _index == _pages.length - 1;

  void _goToSignIn() => Navigator.pushReplacement(
      context, MaterialPageRoute(builder: (_) => const SignInScreen()));

  void _next() {
    if (_isLast) {
      _goToSignIn();
    } else {
      _controller.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                  onPressed: _goToSignIn, child: const Text('Skip')),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (_, i) {
                  final p = _pages[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 180,
                          height: 180,
                          decoration: const BoxDecoration(
                              color: tealSoft, shape: BoxShape.circle),
                          child: Icon(p.icon, size: 84, color: teal),
                        ),
                        const SizedBox(height: 40),
                        Text(p.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: 26, fontWeight: FontWeight.w800)),
                        const SizedBox(height: 14),
                        Text(p.body,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: 16, height: 1.5, color: Colors.black54)),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _index ? teal : tealSoft,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: FilledButton(
                  onPressed: _next,
                  child: Text(_isLast ? 'Get started' : 'Next')),
            ),
          ],
        ),
      ),
    );
  }
}
