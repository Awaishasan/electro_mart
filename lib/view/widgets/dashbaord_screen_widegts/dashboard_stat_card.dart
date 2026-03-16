import 'package:flutter/material.dart';

import '../../../core/utils/app_theme.dart';


/// A stat card displayed at the top of the dashboard.
/// Shows a label, optional icon/badge, currency label, and value.
class DashboardStatCard extends StatelessWidget {
  const DashboardStatCard({
    super.key,
    required this.title,
    required this.value,
    this.subtitle,
    this.badge,
    this.flex = 1,
  });

  final String title;
  final String value;

  /// Small text shown below the title (e.g. "PKR")
  final String? subtitle;

  /// Optional widget shown to the right of the title (e.g. trend arrow, icon)
  final Widget? badge;

  /// Flex factor for use inside a Row
  final int flex;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cardWhite,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                if (badge != null) ...[
                  const SizedBox(width: 6),
                  badge!,
                ],
              ],
            ),
            const SizedBox(height: 8),
            // Subtitle (e.g. "PKR")
            if (subtitle != null)
              Text(
                subtitle!,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textMuted,
                ),
              ),
            const SizedBox(height: 2),
            // Main value
            Text(
              value,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
