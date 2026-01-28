import 'package:flutter/material.dart';
import 'medinow_signin_page.dart';
import 'courses_home_page.dart';
import 'onboarding_dwd_page.dart';
import 'mind_deep_relax_page.dart';
import 'designer_signup_page.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: const Text(
          'Flutter Pages Demo',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Выберите страницу для просмотра:',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 24),
          
          const SizedBox(height: 16),
          
          _buildPageCard(
            context,
            title: 'Medinow Sign In',
            description: 'Медитация с бирюзовым фоном и SVG',
            icon: Icons.login,
            color: const Color(0xFF4DD0E1),
            page: const MedinowSignInPage(),
          ),
          
          const SizedBox(height: 16),
          
          _buildPageCard(
            context,
            title: 'Courses Home',
            description: 'Hello, Habibah + New Course баннер',
            icon: Icons.school,
            color: Colors.purple,
            page: const CoursesHomePage(),
          ),
          
          const SizedBox(height: 16),
          
          _buildPageCard(
            context,
            title: 'Onboarding DWD',
            description: 'Экран Welcome to DWD с иллюстрацией',
            icon: Icons.rocket_launch,
            color: const Color(0xFF4C1D95),
            page: const OnboardingDwdPage(),
          ),
          
          const SizedBox(height: 16),
          
          _buildPageCard(
            context,
            title: 'Mind Deep Relax',
            description: 'Медитация с доком и SVG иллюстрацией',
            icon: Icons.self_improvement,
            color: Colors.orange,
            page: const MindDeepRelaxPage(),
          ),
          
          const SizedBox(height: 16),
          
          _buildPageCard(
            context,
            title: 'Designer Sign Up',
            description: 'Экран Create An Account с логотипом',
            icon: Icons.person_add,
            color: const Color(0xFF4C1D95),
            page: const DesignerSignupPage(),
          ),
        ],
      ),
    );
  }

  Widget _buildPageCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required Widget page,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [
                color.withOpacity(0.1),
                color.withOpacity(0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: color,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

