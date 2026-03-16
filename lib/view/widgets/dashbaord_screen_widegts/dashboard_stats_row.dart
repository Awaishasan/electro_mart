import 'package:flutter/material.dart';
import '../../../core/utils/app_theme.dart';
import 'dashboard_stat_card.dart';

/// Horizontal row showing Total Sales and Today's Orders stat cards.
class DashboardStatsRow extends StatelessWidget {
  const DashboardStatsRow({
    super.key,
    this.totalSales = '1,45,890',
    this.todaysOrders = '18',
  });

  final String totalSales;
  final String todaysOrders;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Total Sales — takes up 2/3 of the row
          DashboardStatCard(
            flex: 2,
            title: 'Total Sales Today',
            subtitle: 'PKR',
            value: totalSales,
            badge: CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.trendGreen,
              child: const Icon(Icons.arrow_upward, size: 16, color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),
          // Today's Orders — takes up 1/3 of the row
          DashboardStatCard(
            title: "Today's\nOrders",
            value: todaysOrders,
            badge: const Icon(Icons.receipt_long, color: AppColors.primary, size: 22),
          ),
        ],
      ),
    );
  }
}
