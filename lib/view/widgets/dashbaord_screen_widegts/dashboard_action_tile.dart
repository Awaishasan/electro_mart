import 'package:electro_mark/core/utils/space_extension.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/app_theme.dart';


class DashboardActionTile extends StatelessWidget {

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Color iconColor;
  final String? sublabel;


  const DashboardActionTile({
    super.key,
    required this.icon,
    required this.label,
    this.onTap,
    this.iconColor = AppColors.primary,
    this.sublabel,
  });



  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.cardWhite,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: iconColor, size: 28),
              12.vertical,
              Text(label, style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
              if (sublabel != null) ...[
              2.vertical,
                Text(sublabel!, style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
