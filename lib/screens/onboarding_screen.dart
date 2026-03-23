import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/custom_button.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController controller = PageController();
  int currentIndex = 0;

  List<Map<String, String>> data = [
    {
      "image": "assets/rose.jpg",
      "title": "Fresh from the farm",
      "desc": "Loose flowers, bouquets, and bulk orders — delivered to your door"
    },
    {
      "image": "assets/rose.jpg",
      "title": "Beautiful arrangements",
      "desc": "Hand-picked flowers just for you"
    },
    {
      "image": "assets/rose.jpg",
      "title": "Fast delivery",
      "desc": "Get flowers delivered in hours"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: controller,
            onPageChanged: (i) => setState(() => currentIndex = i),
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Expanded(
                    flex: 5,
                    child: Image.asset(
                      data[index]["image"]!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ],
              );
            },
          ),


          Positioned(
            top: 50,
            right: 20,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
            child: Text(
              "Skip",
              style: TextStyle(color: Colors.grey.shade400),
            ),
            ),
          ),


          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(20),
              height: 260,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Column(
                children: [
                  Text(
                    data[currentIndex]["title"]!,
                    style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    data[currentIndex]["desc"]!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      data.length,
                      (i) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: currentIndex == i ? 20 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: currentIndex == i
                              ? Colors.pink
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),

                  const Spacer(),

                  CustomButton(
                    text: "Get started",
                    onTap: () {
                      if (currentIndex == data.length - 1) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const LoginScreen()),
                        );
                      } else {
                        controller.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.ease);
                      }
                    },
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}