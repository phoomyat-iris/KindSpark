import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_theme.dart';
import 'package:flutter_application_1/app_background.dart';
import 'package:flutter_application_1/home_nav_button.dart';
import 'package:flutter_application_1/kindspark_logo.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _userData;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    Map<String, dynamic>? data;
    if (user != null) {
      try {
        final doc = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();
        data = doc.data();
      } catch (_) {
        // Fall through to the null-data / fallback display below.
      }
    }
    if (!mounted) return;
    setState(() {
      _userData = data;
      _loading = false;
    });
  }

  String _roleLabel(String? role) {
    switch (role) {
      case 'organizer':
        return 'Organizer';
      case 'volunteer':
        return 'Volunteer';
      default:
        return '—';
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return AppBackground(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            const KindSparkLogo(),
            const SizedBox(height: 12),
            Text(
              'Profile',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.deepPink,
                    fontSize: 22,
                  ),
            ),
            const SizedBox(height: 20),
            if (_loading)
              const Padding(
                padding: EdgeInsets.only(top: 40),
                child: CircularProgressIndicator(),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.primaryPink),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Icon(
                        Icons.account_circle,
                        color: AppColors.deepPink,
                        size: 72,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _ProfileField(
                      label: 'Full Name',
                      value: (_userData?['fullName'] as String?)
                              ?.trim()
                              .isNotEmpty ==
                              true
                          ? _userData!['fullName']
                          : '—',
                    ),
                    _ProfileField(
                      label: 'Username',
                      value: (_userData?['username'] as String?)
                              ?.trim()
                              .isNotEmpty ==
                              true
                          ? _userData!['username']
                          : '—',
                    ),
                    _ProfileField(
                      label: 'Email',
                      value: (_userData?['email'] as String?) ??
                          user?.email ??
                          '—',
                    ),
                    _ProfileField(
                      label: 'Role',
                      value: _roleLabel(_userData?['role'] as String?),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 24),
            HomeNavButton(
              onTap: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileField extends StatelessWidget {
  const _ProfileField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textDark,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
