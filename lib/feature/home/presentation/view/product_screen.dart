
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/category_filter.dart';
import 'package:flutter_task/feature/home/presentation/view/widget/product_grid.dart';

import '../manger/product_cubit.dart';
import '../manger/product_state.dart';
import 'widget/bottom_bar.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'التصنيفات',
          style: TextStyle(
            color: Color(0xFF0E3C6E),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Color(0xFF0E3C6E)),
            onPressed: () {},
          ),
        ],
        leading: const SizedBox.shrink(),
      ),
      body: Column(
        children: [
          const SizedBox(height: 8),
          CategoryFilter(),
          const SizedBox(height: 8),
          const Expanded(child: ProductGrid()),
          BottomBar(),
        ],
      ),
    );
  }
}





