import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onFinish;

  const OnboardingScreen({super.key, required this.onFinish});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  int index = 0;

  final List<String> texts = [
    'คุณมีอะไรให้ทำแล้วหรือยัง?',
    'ถ้ายัง ลองนึกดูดีๆว่าแม่สั่งอะไรไว้',
    'นึกออกแล้วก็มาบันทึกกันเลย!',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: PageView.builder(
        controller: controller,
        itemCount: texts.length,
        onPageChanged: (i) => setState(() => index = i),
        itemBuilder: (_, i) {
          return Container(
            padding: const EdgeInsets.all(24),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  texts[i],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isDark ? Colors.red : Colors.orange,
                  ),
                  child: Text(
                    i == texts.length - 1 ? 'เริ่มเลย' : 'Next',
                    style: TextStyle(
                      color:
                          Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                  onPressed: () {
                    if (i == texts.length - 1) {
                      widget.onFinish();
                    } else {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease,
                      );
                    }
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
