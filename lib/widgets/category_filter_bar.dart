import 'package:material_ui/material_ui.dart';
import '../core/theme/app_colors.dart';
import '../models/destination.dart';

/// Daftar filter kategori horizontal menggunakan ListView.
class CategoryFilterBar extends StatelessWidget {
  const CategoryFilterBar({
    super.key,
    required this.selectedCategory,
    required this.onlyFavorites,
    required this.onSelectCategory,
  });

  final DestinationCategory selectedCategory;
  final bool onlyFavorites;
  final ValueChanged<DestinationCategory> onSelectCategory;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: DestinationCategory.values.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = DestinationCategory.values[index];
          final isSelected = !onlyFavorites && selectedCategory == category;

          return InkWell(
            onTap: () => onSelectCategory(category),
            borderRadius: BorderRadius.circular(24),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.deepEspresso
                    : AppColors.cardSurface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: isSelected
                      ? AppColors.deepEspresso
                      : AppColors.ivoryBorder,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.deepEspresso.withValues(alpha: 0.22),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    category.icon,
                    size: 16,
                    color: isSelected
                        ? AppColors.sageOlive
                        : AppColors.warmCaramel,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    category.label,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? AppColors.warmIvory
                          : AppColors.deepEspresso,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
