import 'package:flutter/material.dart';
import 'package:workshop_4/views/login_view.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              const Padding(
                padding: EdgeInsets.all(10),
                child: SizedBox(
                  width: 300,
                  child: Text(
                    'Define yourself in your unique way.',
                    style: TextStyle(fontSize: 50, fontWeight: FontWeight.w900),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 60),
                child: Image.asset(
                  'assets/images/image_1.png',
                  height: 550,
                  width: double.maxFinite,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
          InkWell(
            onTap: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginView()),
            ),
            child: Container(
              width: 340,
              height: 54,
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xff1A1A1A),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Get Started', style: TextStyle(color: Colors.white)),
                    SizedBox(width: 20),
                    Icon(Icons.arrow_forward, color: Colors.white),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
