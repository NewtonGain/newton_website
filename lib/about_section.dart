import 'package:flutter/material.dart';
import 'package:newton_website/constants.dart';
import 'package:newton_website/responsive_layout.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(kDefaultPadding * 2),
      color: Colors.black.withOpacity(0.1),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kMaxWidth),
          child: Column(
            children: [
              Text(
                "About Me",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: kDefaultPadding * 2),
              const ResponsiveLayout(
                mobileBody: AboutMobile(),
                tabletBody: AboutDesktop(),
                desktopBody: AboutDesktop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Desktop/Tablet layout for About
class AboutDesktop extends StatelessWidget {
  const AboutDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildBio(context)),
        const SizedBox(width: kDefaultPadding * 2),
        Expanded(child: _buildSkills(context)),
      ],
    );
  }
}

// Mobile layout for About
class AboutMobile extends StatelessWidget {
  const AboutMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildBio(context),
        const SizedBox(height: kDefaultPadding * 2),
        _buildSkills(context),
      ],
    );
  }
}

// Extracted Bio Widget
Widget _buildBio(BuildContext context) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Who I Am",
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: kDefaultPadding),
      Text(
        "I am a passionate Flutter developer with 4 years in the software industry. I specialize in creating pixel-perfect, smooth UIs and robust backend integrations. My experience spans from legacy systems to modern, cloud-native architectures.\n\nWhen I'm not coding, I enjoy contributing to open-source projects and mentoring junior developers.",
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    ],
  );
}

// Extracted Skills Widget
Widget _buildSkills(BuildContext context) {
  final skills = [
    "Flutter",
    "Dart",
    "Firebase",
    "REST APIs",
    "Bloc",
    "Riverpod",
    "Provider",
    "UI/UX Design",
    "Agile",
    "CI/CD",
    "Native Android",
    "Native iOS",
  ];

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "My Skillset",
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: kDefaultPadding),
      Wrap(
        spacing: 10.0,
        runSpacing: 10.0,
        children: skills
            .map(
              (skill) => Chip(
                label: Text(skill),
                backgroundColor: Theme.of(
                  context,
                ).primaryColor.withOpacity(0.2),
                labelStyle: const TextStyle(color: Colors.white),
              ),
            )
            .toList(),
      ),
    ],
  );
}
