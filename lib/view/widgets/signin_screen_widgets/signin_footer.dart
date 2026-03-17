import 'package:flutter/material.dart';
import '../../../core/utils/app_theme.dart';
import '../../../core/utils/space_extension.dart';

class SigninFooter extends StatelessWidget {
  const SigninFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ── Divider ──
        Row(
          children: [
            const Expanded(
              child: Divider(color: AppColors.textMuted, thickness: 0.4),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: const Text(
                'or',
                style: TextStyle(color: AppColors.textMuted, fontSize: 13),
              ),
            ),
            const Expanded(
              child: Divider(color: AppColors.textMuted, thickness: 0.4),
            ),
          ],
        ),
        20.vertical,

        // ── Contact Admin ──
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Don't have an account? ",
              style: TextStyle(color: AppColors.textMuted, fontSize: 13),
            ),
            GestureDetector(
              onTap: () {
                // TODO: navigate to signup
              },
              child: const Text(
                'Contact Admin',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}