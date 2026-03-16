import 'package:flutter/material.dart';

import '../../../core/utils/app_theme.dart';

/// Top header row: app name, location, and avatar.
class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    this.storeName = 'ElectroMark',
    this.location = 'Sahiwal',
    this.avatarLabel = 'A',
  });

  final String storeName;
  final String location;
  final String avatarLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Store name + location
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  storeName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 14, color: AppColors.textMuted),
                    const SizedBox(width: 2),
                    Text(
                      location,
                      style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.avatarBlue,
            child: Text(
              avatarLabel,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textLight,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
