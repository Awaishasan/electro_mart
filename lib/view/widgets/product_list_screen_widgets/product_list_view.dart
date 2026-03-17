import 'package:flutter/material.dart';
import '../../../core/utils/app_theme.dart';
import 'product_card.dart';
import 'product_quick_view_sheet.dart';

// Temporary model — replace with your Supabase model
class ProductModel {
  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.category,
    required this.icon,
  });
  final String   id;
  final String   name;
  final int      price;
  final int      stock;
  final String   category;
  final IconData icon;
}

// Dummy data — replace with Supabase fetch
const _dummyProducts = [
  ProductModel(id:'1', name:'Samsung Galaxy S24', price:189999, stock:12, category:'Phones',      icon: Icons.smartphone_rounded),
  ProductModel(id:'2', name:'MacBook Air M2',     price:349999, stock:5,  category:'Appliances',  icon: Icons.laptop_rounded),
  ProductModel(id:'3', name:'AirPods Pro',        price:89999,  stock:20, category:'Accessories', icon: Icons.headphones_rounded),
  ProductModel(id:'4', name:'Sony WH-1000XM5',   price:79999,  stock:8,  category:'Accessories', icon: Icons.headset_rounded),
  ProductModel(id:'5', name:'iPhone 15 Pro',      price:459999, stock:6,  category:'Phones',      icon: Icons.phone_iphone_rounded),
  ProductModel(id:'6', name:'Samsung 55" QLED',  price:289999, stock:3,  category:'Appliances',  icon: Icons.tv_rounded),
];

class ProductListView extends StatelessWidget {
  const ProductListView({
    super.key,
    required this.searchQuery,
    required this.category,
    required this.onRefresh,
  });

  final String        searchQuery;
  final String        category;
  final RefreshCallback onRefresh;

  List<ProductModel> get _filtered => _dummyProducts.where((p) {
    final matchCat  = p.category == category;
    final matchSearch = searchQuery.isEmpty ||
        p.name.toLowerCase().contains(searchQuery.toLowerCase());
    return matchCat && matchSearch;
  }).toList();

  void _showQuickView(BuildContext context, ProductModel product) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xff1f1d2e),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => ProductQuickViewSheet(product: product),
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = _filtered;

    if (products.isEmpty) {
      return const Center(
        child: Text(
          'No products found',
          style: TextStyle(color: AppColors.textMuted, fontSize: 14),
        ),
      );
    }

    return RefreshIndicator(
      color: AppColors.primary,
      backgroundColor: const Color(0xff1f1d2e),
      onRefresh: onRefresh,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        itemCount: products.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) => ProductCard(
          product: products[index],
          onTap: () => _showQuickView(context, products[index]),
          onAdd: () {

          },
        ),
      ),
    );
  }
}