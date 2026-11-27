import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_theme.dart';

class KindSparkLogo extends StatelessWidget {
  const KindSparkLogo({super.key, this.tagline});

  final String? tagline;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.auto_awesome, color: AppColors.textDark, size: 22),
            SizedBox(width: 6),
            Text(
              'KindSpark',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
        if (tagline != null) ...[
          const SizedBox(height: 8),
          Text(
            tagline!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.deepPink,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ],
    );
  }
}
