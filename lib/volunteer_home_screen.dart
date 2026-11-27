import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_theme.dart';
import 'package:flutter_application_1/app_background.dart';
import 'package:flutter_application_1/kindspark_logo.dart';
import 'package:flutter_application_1/training_modules.dart';
import 'package:flutter_application_1/profile_screen.dart';
import 'browse_events_screen.dart';
import 'certificate_screen.dart';

class VolunteerHomeScreen extends StatelessWidget {
  const VolunteerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      actions: [
        IconButton(
          icon: const Icon(Icons.account_circle, color: AppColors.textDark),
          tooltip: 'Profile',
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const ProfileScreen()),
          ),
        ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const KindSparkLogo(tagline: 'Explore our features to get started!'),
            const SizedBox(height: 40),
            _HomeTile(
              label: 'Training Modules',
              filled: false,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const Screen5()),
              ),
            ),
            const SizedBox(height: 16),
            _HomeTile(
              label: 'Register',
              filled: false,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const BrowseEventsScreen()),
              ),
            ),
            const SizedBox(height: 16),
            _HomeTile(
              label: 'Certificate',
              filled: true,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CertificateScreen()),
              ),
            ),
            const SizedBox(height: 56),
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
}

class _HomeTile extends StatelessWidget {
  const _HomeTile({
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

