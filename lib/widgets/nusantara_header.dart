import 'package:material_ui/material_ui.dart';
import '../core/theme/app_colors.dart';

/// Header editorial utama dengan identitas aplikasi dan tombol filter favorit.
class NusantaraHeader extends StatelessWidget {
  const NusantaraHeader({
    super.key,
    required this.favoriteCount,
    required this.onlyFavorites,
    required this.onToggleFavorites,
  });

  final int favoriteCount;
  final bool onlyFavorites;
  final VoidCallback onToggleFavorites;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.warmCaramel,
                  AppColors.deepEspresso,
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.deepEspresso.withValues(alpha: 0.22),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.explore_rounded,
              color: AppColors.warmIvory,
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'WISATA DOMESTIK INDONESIA',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                    color: AppColors.warmCaramel,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Jelajah Nusantara',
                  style: Theme.of(context).textTheme.headlineSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: onToggleFavorites,
            borderRadius: BorderRadius.circular(24),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
              decoration: BoxDecoration(
                color: onlyFavorites
                    ? AppColors.deepEspresso
                    : AppColors.cardSurface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: onlyFavorites
                      ? AppColors.deepEspresso
                      : AppColors.ivoryBorder,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.deepEspresso.withValues(alpha: 0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    onlyFavorites
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    size: 18,
                    color: onlyFavorites
                        ? AppColors.sageOlive
                        : AppColors.warmCaramel,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '$favoriteCount',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: onlyFavorites
                          ? AppColors.warmIvory
                          : AppColors.deepEspresso,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
