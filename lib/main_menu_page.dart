import 'package:flutter/material.dart';
import 'medinow_signin_page.dart';
import 'courses_home_page.dart';
import 'onboarding_dwd_page.dart';
import 'mind_deep_relax_page.dart';
import 'designer_signup_page.dart';

/// Главное меню для быстрого открытия всех страниц.
class MainMenuPage extends StatelessWidget {
  const MainMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Screens Gallery'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildItem(
            context,
            title: 'Medinow Sign In',
            subtitle: 'Медитация с бирюзовым фоном и SVG',
            page: const MedinowSignInPage(),
          ),
          _buildItem(
            context,
            title: 'Courses Home',
            subtitle: 'Hello, Habibah + New Course баннер',
            page: const CoursesHomePage(),
          ),
          _buildItem(
            context,
            title: 'Onboarding DWD',
            subtitle: 'Экран Welcome to DWD с иллюстрацией',
            page: const OnboardingDwdPage(),
          ),
          _buildItem(
            context,
            title: 'Mind Deep Relax',
            subtitle: 'Медитация с доком и SVG иллюстрацией',
            page: const MindDeepRelaxPage(),
          ),
          _buildItem(
            context,
            title: 'Designer Sign Up',
            subtitle: 'Экран Create An Account с логотипом',
            page: const DesignerSignupPage(),
          ),
        ],
      ),
    );
  }

  Widget _buildItem(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Widget page,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => page),
          );
        },
      ),
    );
  }
}


