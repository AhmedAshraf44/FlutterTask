import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../manger/product_cubit.dart';
import '../../manger/product_state.dart';

class CategoryFilter extends StatelessWidget {
  const CategoryFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        return SizedBox(
          height: 40,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            scrollDirection: Axis.horizontal,
            itemCount: ProductCubit.categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final category = ProductCubit.categories[index];
              final isSelected = category == state.selectedCategory;
              return GestureDetector(
                onTap: () {
                  context.read<ProductCubit>().selectCategory(category);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFD9E9FF) : const Color(0xFFF5FAFF),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected ? const Color(0xFF7AB0FF) : Colors.transparent,
                    ),
                  ),
                  child: Row(
                    children: [
                      if (isSelected)
                        const Icon(
                          Icons.check,
                          size: 16,
                          color: Color(0xFF7AB0FF),
                        ),
                      if (isSelected) const SizedBox(width: 4),
                      Text(
                        category,
                        style: TextStyle(
                          color: isSelected ? const Color(0xFF7AB0FF) : const Color(0xFF0E3C6E),
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
