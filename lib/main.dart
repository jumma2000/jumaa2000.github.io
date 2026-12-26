import 'package:flutter/material.dart';
import 'core/app_theme.dart';
import 'pages/home_page.dart';
import 'pages/about_page.dart';
import 'pages/projects_page.dart';
import 'pages/skills_page.dart';
import 'pages/contact_page.dart';
import 'widgets/custom_navbar.dart';
import 'widgets/footer.dart';

void main() => runApp(const JumaaPortfolioApp());

class JumaaPortfolioApp extends StatelessWidget {
  const JumaaPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'جمعة ضو - الموقع الشخصي',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomNavbar(
            currentIndex: _index,
            onTap: (i) => setState(() => _index = i),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  IndexedStack(
                    index: _index,
                    children: [
                      HomePage(goTo: (i) => setState(() => _index = i)),
                      const AboutPage(),
                      const ProjectsPage(),
                      const SkillsPage(),
                      const ContactPage(),
                    ],
                  ),
                  const Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}