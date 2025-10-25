import 'package:flutter/material.dart';
import 'package:newton_website/constants.dart';
import 'package:newton_website/project_card.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data - replace with your projects
    final projects = [
      {
        "title": "Project Alpha",
        "description": "A cross-platform social media app built with Flutter and Firebase.",
        "github": "https://github.com/NewtonGain",
        "demo": "https://github.com/NewtonGain",
      },
      {
        "title": "Project Beta",
        "description": "An e-commerce web app using Flutter Web and Stripe.",
        "github": "https://github.com/NewtonGain",
      },
      {
        "title": "Project Gamma",
        "description": "A complex data visualization tool for a financial services client.",
        "demo": "https://github.com/NewtonGain",
      },
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(kDefaultPadding * 2),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kMaxWidth),
          child: Column(
            children: [
              Text(
                "My Work",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: kDefaultPadding * 2),
              LayoutBuilder(
                builder: (context, constraints) {
                  // Adjust grid columns based on width
                  int crossAxisCount = 3;
                  if (constraints.maxWidth < kDesktopBreakpoint) {
                    crossAxisCount = 2;
                  }
                  if (constraints.maxWidth < kTabletBreakpoint) {
                    crossAxisCount = 1;
                  }
                  
                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      childAspectRatio: 0.75, // Adjust this ratio
                      crossAxisSpacing: kDefaultPadding,
                      mainAxisSpacing: kDefaultPadding,
                    ),
                    itemCount: projects.length,
                    shrinkWrap: true, // Important for GridView in Column
                    physics: const NeverScrollableScrollPhysics(), // Parent is scrollable
                    itemBuilder: (context, index) {
                      final project = projects[index];
                      return ProjectCard(
                        title: project["title"]!,
                        description: project["description"]!,
                        githubUrl: project["github"],
                        liveDemoUrl: project["demo"],
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}