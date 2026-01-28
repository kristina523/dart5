import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Экран регистрации "Create An Account" для Design With Designers.
class DesignerSignupPage extends StatelessWidget {
  const DesignerSignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF4C1D95)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Главное меню',
          style: TextStyle(
            color: Color(0xFF4C1D95),
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 24),
              // Логотип сверху
              Center(
                child: SizedBox(
                  width: 200,
                  height: 200,
                  child: SvgPicture.asset(
                    'lib/assets/designer_logo.svg',
                    fit: BoxFit.contain,
                    width: 200,
                    height: 200,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Create An Account',
                style: TextStyle(
                  color: Color(0xFF4C1D95),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 40),

              // Name
              const _FieldLabel('Name'),
              const SizedBox(height: 8),
              const _OutlinedField(
                text: 'Design Withdesigners',
              ),
              const SizedBox(height: 28),

              // Email
              const _FieldLabel('Email Address'),
              const SizedBox(height: 8),
              const _OutlinedField(
                icon: Icons.mail_outline,
                text: 'designwithdesigners@gmail.com',
              ),
              const SizedBox(height: 28),

              // Password
              const _FieldLabel('Password'),
              const SizedBox(height: 8),
              const _OutlinedField(
                icon: Icons.lock_outline,
                text: 'DesignWITHdesigners12345',
                hasEye: true,
              ),
              const SizedBox(height: 28),

              // Confirm Password
              const _FieldLabel('Confirm Password'),
              const SizedBox(height: 8),
              const _OutlinedField(
                icon: Icons.lock_outline,
                text: 'DesignWITHdesigners12345',
                hasEye: true,
              ),
              const SizedBox(height: 40),

              // SIGN UP button
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3D0C7C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'SIGN UP',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Have an account already? Log in
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Text(
                    'Have an account already?  ',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  Text(
                    'Log in',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF4C1D95),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;

  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Color(0xFF4C1D95),
        ),
      ),
    );
  }
}

class _OutlinedField extends StatelessWidget {
  final IconData? icon;
  final String text;
  final bool hasEye;

  const _OutlinedField({
    this.icon,
    required this.text,
    this.hasEye = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF5B21B6),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          const SizedBox(width: 16),
          if (icon != null) ...[
            Icon(icon, color: const Color(0xFF5B21B6)),
            const SizedBox(width: 16),
          ],
          Expanded(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black,
              ),
            ),
          ),
          if (hasEye)
            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(
                Icons.visibility_off_outlined,
                color: Color(0xFF9CA3AF),
              ),
            ),
        ],
      ),
    );
  }
}


