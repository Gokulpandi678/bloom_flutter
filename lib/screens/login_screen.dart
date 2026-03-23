import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'profile_screen.dart';
import '../../widgets/custom_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  void login() async {
  final url = Uri.parse("http://localhost:5000/api/v1/auth/login");

  await launchUrl(url, mode: LaunchMode.externalApplication);
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF6A7F65), Color(0xFFE6C79C)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          const Positioned(
            top: 120,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text("Bloom",
                    style:
                        TextStyle(fontSize: 36, color: Colors.white)),
                SizedBox(height: 5),
                Text("Fresh flowers, delivered",
                    style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(20),
              height: 420,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Welcome back",
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),


                  const SizedBox(height: 140),
                  CustomButton(
                    text: "Continue with Google",
                    color: Colors.blue.shade700,
                    onTap: () {
                      login();
                    },
                  ),
                  const Spacer(),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}