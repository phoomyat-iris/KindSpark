import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_theme.dart';

class HomeNavButton extends StatelessWidget {
  const HomeNavButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IconButton(
        onPressed: onTap,
        tooltip: 'Back to home',
        icon: const Icon(Icons.home_rounded, color: AppColors.deepPink),
        iconSize: 32,
      ),
    );
  }
}
