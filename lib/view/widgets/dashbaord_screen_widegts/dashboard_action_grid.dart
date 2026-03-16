import 'package:flutter/material.dart';
import 'dashboard_action_tile.dart';

/// Grid of quick-action tiles: New Order, Products, Customers,
/// Installments, and Reports.
class DashboardActionGrid extends StatelessWidget {
  const DashboardActionGrid({super.key});

  /// Builds a single row of tiles with even horizontal spacing.
  Widget _row(List<Widget> tiles) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          for (int i = 0; i < tiles.length; i++) ...[
            if (i > 0) const SizedBox(width: 12),
            tiles[i],
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Row 1 — New Order | Products
        _row([
          DashboardActionTile(
            icon: Icons.shopping_cart_rounded,
            label: 'New Order',
            onTap: () {},
          ),
          DashboardActionTile(
            icon: Icons.inventory_2_rounded,
            label: 'Products',
            onTap: () {},
          ),
        ]),
        const SizedBox(height: 12),
        // Row 2 — Customers (single tile, half width)
        _row([
          DashboardActionTile(
            icon: Icons.people_alt_rounded,
            label: 'Customers',
            onTap: () {},
          ),
          const Expanded(child: SizedBox()),
        ]),
        const SizedBox(height: 12),
        // Row 3 — Installments | Reports
        _row([
          DashboardActionTile(
            icon: Icons.calendar_month_rounded,
            label: 'Installments',
            sublabel: '#00BFFF',
            onTap: () {},
          ),
          DashboardActionTile(
            icon: Icons.trending_up_rounded,
            label: 'Reports',
            sublabel: '#121212',
            onTap: () {},
          ),
        ]),
      ],
    );
  }
}
