import 'package:flutter/material.dart';
import 'package:newton_website/about_section.dart';
import 'package:newton_website/constants.dart';
import 'package:newton_website/contact_section.dart';
import 'package:newton_website/home_section.dart';
import 'package:newton_website/projects_section.dart';
import 'package:newton_website/responsive_layout.dart';

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  // Keys for scrolling
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  final ScrollController _scrollController = ScrollController();
  static const String _yourName = "Newton Gain";

  void _scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      drawer: _buildDrawer(),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            HomeSection(
              key: _homeKey,
              onProjectsClicked: () => _scrollToSection(_projectsKey),
            ),
            AboutSection(key: _aboutKey),
            ProjectsSection(key: _projectsKey),
            ContactSection(key: _contactKey),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        _yourName,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      actions: [
        ResponsiveLayout(
          mobileBody: const SizedBox.shrink(),
          tabletBody: NavButtonsRow(
            onNavButtonPressed: _scrollToSection,
            homeKey: _homeKey,
            aboutKey: _aboutKey,
            projectsKey: _projectsKey,
            contactKey: _contactKey,
          ),
          desktopBody: NavButtonsRow(
            onNavButtonPressed: _scrollToSection,
            homeKey: _homeKey,
            aboutKey: _aboutKey,
            projectsKey: _projectsKey,
            contactKey: _contactKey,
          ),
        ),
      ],
    );
  }

  Widget _buildDrawer() {
    return ResponsiveLayout(
      mobileBody: NavDrawer(
        yourName: _yourName,
        onNavButtonPressed: (key) {
          _scrollToSection(key);
          Navigator.pop(context); // Close the drawer
        },
        homeKey: _homeKey,
        aboutKey: _aboutKey,
        projectsKey: _projectsKey,
        contactKey: _contactKey,
      ),
      tabletBody: const SizedBox.shrink(),
      desktopBody: const SizedBox.shrink(),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(kDefaultPadding),
      color: Colors.black.withOpacity(0.2),
      child: const Center(
        child: Text(
          "© ${2025} $_yourName. Built with Flutter.",
          style: TextStyle(color: Colors.white54),
        ),
      ),
    );
  }
}

// Extracted NavButtonsRow for AppBar
class NavButtonsRow extends StatelessWidget {
  final Function(GlobalKey) onNavButtonPressed;
  final GlobalKey homeKey;
  final GlobalKey aboutKey;
  final GlobalKey projectsKey;
  final GlobalKey contactKey;

  const NavButtonsRow({
    super.key,
    required this.onNavButtonPressed,
    required this.homeKey,
    required this.aboutKey,
    required this.projectsKey,
    required this.contactKey,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _navButton("Home", homeKey),
        _navButton("About", aboutKey),
        _navButton("Projects", projectsKey),
        _navButton("Contact", contactKey),
        const SizedBox(width: kDefaultPadding),
      ],
    );
  }

  Widget _navButton(String text, GlobalKey key) {
    return TextButton(
      onPressed: () => onNavButtonPressed(key),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}

// Extracted NavDrawer for mobile
class NavDrawer extends StatelessWidget {
  final String yourName;
  final Function(GlobalKey) onNavButtonPressed;
  final GlobalKey homeKey;
  final GlobalKey aboutKey;
  final GlobalKey projectsKey;
  final GlobalKey contactKey;

  const NavDrawer({
    super.key,
    required this.yourName,
    required this.onNavButtonPressed,
    required this.homeKey,
    required this.aboutKey,
    required this.projectsKey,
    required this.contactKey,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).primaryColor),
            child: Text(
              yourName,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(color: Colors.white),
            ),
          ),
          _drawerNavItem("Home", homeKey),
          _drawerNavItem("About", aboutKey),
          _drawerNavItem("Projects", projectsKey),
          _drawerNavItem("Contact", contactKey),
        ],
      ),
    );
  }

  Widget _drawerNavItem(String text, GlobalKey key) {
    return ListTile(
      title: Text(text, style: const TextStyle(fontSize: 18)),
      onTap: () => onNavButtonPressed(key),
    );
  }
}
