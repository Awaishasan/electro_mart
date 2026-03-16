import 'package:electro_mark/core/utils/space_extension.dart';
import 'package:electro_mark/view/widgets/dashbaord_screen_widegts/app_bottom_nav_bar.dart';
import 'package:electro_mark/view/widgets/dashbaord_screen_widegts/dashboard_action_grid.dart';
import 'package:electro_mark/view/widgets/dashbaord_screen_widegts/dashboard_header.dart';
import 'package:electro_mark/view/widgets/dashbaord_screen_widegts/dashboard_stats_row.dart';
import 'package:flutter/material.dart';

import '../../core/utils/app_theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _navIndex,
        onTap: (index) => setState(() => _navIndex = index),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            const DashboardHeader(),
            20.vertical,
            const DashboardStatsRow(),
            20.vertical,
            const DashboardActionGrid(),
          ],
        ),
      ),
    );
  }
}
