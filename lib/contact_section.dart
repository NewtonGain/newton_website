import 'package:flutter/material.dart';
import 'package:newton_website/constants.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _launchURL(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(kDefaultPadding * 2),
      color: Colors.black.withOpacity(0.1),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: kMaxWidth / 2),
          child: Column(
            children: [
              Text(
                "Get In Touch",
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: kDefaultPadding),
              Text(
                "I'm always open to discussing new projects or opportunities. Feel free to send me an email or connect with me on social media.",
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: kDefaultPadding * 2),
              ElevatedButton.icon(
                icon: const Icon(Icons.email),
                label: const Text("newtongain7@gmail.com"),
                onPressed: () => _launchURL("mailto:newtongain7@gmail.com"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),
              const SizedBox(height: kDefaultPadding),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _socialButton(
                    icon: FontAwesomeIcons.github,
                    url: "https://github.com/NewtonGain",
                  ),
                  _socialButton(
                    icon: FontAwesomeIcons.linkedin,
                    url: "https://www.linkedin.com/in/newton-gain-6678a0302/",
                  ),
                  _socialButton(
                    icon: FontAwesomeIcons.facebook,
                    url: "https://www.facebook.com/newton.gain.96",
                  ),
                  _socialButton(
                    icon: FontAwesomeIcons.whatsapp,
                    url: "whatsapp://send?phone=+8801517820111",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _socialButton({required IconData icon, required String url}) {
    return IconButton(
      icon: FaIcon(icon),
      iconSize: 30,
      onPressed: () => _launchURL(url),
      tooltip: url,
    );
  }
}
