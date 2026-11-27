import 'package:flutter/material.dart';
import 'package:flutter_application_1/models.dart';
import 'package:flutter_application_1/app_theme.dart';
import 'package:flutter_application_1/app_background.dart';
import 'package:flutter_application_1/kindspark_logo.dart';
import 'login_screen.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const KindSparkLogo(tagline: 'Spread kindness, connect better'),
            const SizedBox(height: 48),
            _RoleButton(
              label: 'ORGANIZER',
              filled: false,
              onTap: () => _goToLogin(context, UserRole.organizer),
            ),
            const SizedBox(height: 16),
            _RoleButton(
              label: 'VOLUNTEER',
              filled: true,
              onTap: () => _goToLogin(context, UserRole.volunteer),
            ),
            const SizedBox(height: 64),
            const Icon(
              Icons.volunteer_activism_rounded,
              color: AppColors.primaryPink,
              size: 96,
            ),
          ],
        ),
      ),
    );
  }

  void _goToLogin(BuildContext context, UserRole role) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => LoginScreen(role: role)),
    );
  }
}

class _RoleButton extends StatelessWidget {
  const _RoleButton({
    required this.label,
    required this.filled,
    required this.onTap,
  });

  final String label;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: filled ? AppColors.primaryPink : AppColors.white,
        ),
        child: Text(label),
      ),
    );
  }
}
