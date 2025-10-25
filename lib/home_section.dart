import 'package:flutter/material.dart';
import 'package:newton_website/constants.dart';

class HomeSection extends StatelessWidget {
  final VoidCallback onProjectsClicked;

  const HomeSection({super.key, required this.onProjectsClicked});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Use screen height for hero section
      height: MediaQuery.of(context).size.height * 0.9,
      width: double.infinity,
      padding: const EdgeInsets.all(kDefaultPadding),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kMaxWidth),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hello, I'm",
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium?.copyWith(color: Colors.white70),
              ),
              Text(
                "Newton Gain",
                style: Theme.of(context).textTheme.displaySmall,
              ),
              Text(
                "Senior Flutter Developer",
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium?.copyWith(color: Colors.blueAccent),
              ),
              const SizedBox(height: kDefaultPadding),
              Text(
                "I build beautiful, high-performance applications for web, windows and android. With 4 years of experience, I turn complex problems into elegant solutions.",
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(fontSize: 18),
              ),
              const SizedBox(height: kDefaultPadding * 2),
              ElevatedButton(
                onPressed: onProjectsClicked,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 20,
                  ),
                ),
                child: Text(
                  "View My Work",
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
