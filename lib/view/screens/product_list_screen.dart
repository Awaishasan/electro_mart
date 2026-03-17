import 'package:flutter/material.dart';
import '../../core/utils/app_theme.dart';
import '../../core/utils/space_extension.dart';
import '../widgets/product_list_screen_widgets/product_app_bar.dart';
import '../widgets/product_list_screen_widgets/product_category_chips.dart';
import '../widgets/product_list_screen_widgets/product_list_view.dart';
import '../widgets/product_list_screen_widgets/product_search_bar.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String _selectedCategory = 'Phones';
  String _searchQuery      = '';

  final List<String> _categories = ['Phones', 'Accessories', 'Appliances'];

  void _onCategoryChanged(String category) =>
      setState(() => _selectedCategory = category);

  void _onSearchChanged(String query) =>
      setState(() => _searchQuery = query);

  Future<void> _onRefresh() async {

    await Future.delayed(const Duration(seconds: 1));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: ProductAppBar(onRefresh: _onRefresh),
      body: Column(
        children: [
          ProductSearchBar(onChanged: _onSearchChanged),
          12.vertical,
          ProductCategoryChips(
            categories: _categories,
            selected: _selectedCategory,
            onSelected: _onCategoryChanged,
          ),
          12.vertical,
          Expanded(
            child: ProductListView(
              searchQuery: _searchQuery,
              category: _selectedCategory,
              onRefresh: _onRefresh,
            ),
          ),
        ],
      ),
    );
  }
}