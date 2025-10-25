import 'package:flutter/material.dart';
import 'package:newton_website/constants.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectCard extends StatelessWidget {
  final String title;
  final String description;
  final String? githubUrl;
  final String? liveDemoUrl;
  
  const ProjectCard({
    super.key, 
    required this.title, 
    required this.description, 
    this.githubUrl, 
    this.liveDemoUrl,
  });

  Future<void> _launchURL(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      // In a real app, you'd show a snackbar or alert
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: const Color(0xFF1E1E1E),
      child: Padding(
        padding: const EdgeInsets.all(kDefaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Placeholder for project image
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.black.withOpacity(0.3),
              child: const Center(
                child: Icon(Icons.image_outlined, size: 50, color: Colors.white38),
              ),
            ),
            const SizedBox(height: kDefaultPadding),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: kDefaultPadding / 2),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const Spacer(), // Pushes links to the bottom
            Row(
              children: [
                if (githubUrl != null)
                  TextButton.icon(
                    icon: const Icon(Icons.code),
                    label: const Text("GitHub"),
                    onPressed: () => _launchURL(githubUrl!),
                  ),
                if (liveDemoUrl != null)
                  TextButton.icon(
                    icon: const Icon(Icons.public),
                    label: const Text("Live Demo"),
                    onPressed: () => _launchURL(liveDemoUrl!),
                  ),
              ],
            )
          ],
        ),
      ),
    );
  }
}