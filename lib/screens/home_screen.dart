import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../models/destination.dart';
import '../providers/destination_provider.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/destination_detail_sheet.dart';
import '../widgets/destination_grid_card.dart';
import '../widgets/destination_search_bar.dart';
import '../widgets/nusantara_header.dart';
import '../widgets/popular_destination_card.dart';

/// Halaman utama tunggal (Single Screen) aplikasi Jelajah Nusantara.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openDestinationDetail(Destination destination) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DestinationDetailSheet(destination: destination),
    );
  }

  void _clearSearch(DestinationProvider provider) {
    _searchController.clear();
    provider.setSearchQuery('');
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DestinationProvider>();
    final popularList = provider.popularDestinations;
    final filteredList = provider.filteredDestinations;
    final showPopularSection =
        provider.searchQuery.isEmpty && !provider.onlyFavorites;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              NusantaraHeader(
                favoriteCount: provider.favoriteCount,
                onlyFavorites: provider.onlyFavorites,
                onToggleFavorites: provider.toggleOnlyFavorites,
              ),
              DestinationSearchBar(
                controller: _searchController,
                query: provider.searchQuery,
                onChanged: provider.setSearchQuery,
                onClear: () => _clearSearch(provider),
              ),
              const SizedBox(height: 14),
              CategoryFilterBar(
                selectedCategory: provider.selectedCategory,
                onlyFavorites: provider.onlyFavorites,
                onSelectCategory: provider.setCategory,
              ),
              const SizedBox(height: 18),
              if (showPopularSection) ...[
                const _SectionHeader(
                  title: 'Destinasi Populer',
                  badgeText: 'Pilihan Editor',
                  badgeColor: AppColors.warmCaramel,
                  badgeTextColor: AppColors.warmIvory,
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 212,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    itemCount: popularList.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      final destination = popularList[index];
                      return PopularDestinationCard(
                        destination: destination,
                        isFavorite: provider.isFavorite(destination.id),
                        onTap: () => _openDestinationDetail(destination),
                        onFavoriteTap: () =>
                            provider.toggleFavorite(destination.id),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 22),
              ],
              _SectionHeader(
                title: provider.onlyFavorites
                    ? 'Destinasi Favorit Anda'
                    : 'Jelajahi Indonesia',
                badgeText: '${filteredList.length} Lokasi',
                badgeColor: AppColors.sageOlive,
                badgeTextColor: AppColors.deepEspresso,
              ),
              const SizedBox(height: 12),
              if (filteredList.isEmpty)
                _EmptyDestinationState(
                  onlyFavorites: provider.onlyFavorites,
                  onReset: () {
                    _searchController.clear();
                    provider.resetFilters();
                  },
                )
              else
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: filteredList.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.69,
                    ),
                    itemBuilder: (context, index) {
                      final destination = filteredList[index];
                      return DestinationGridCard(
                        destination: destination,
                        isFavorite: provider.isFavorite(destination.id),
                        onTap: () => _openDestinationDetail(destination),
                        onFavoriteTap: () =>
                            provider.toggleFavorite(destination.id),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.badgeText,
    required this.badgeColor,
    required this.badgeTextColor,
  });

  final String title;
  final String badgeText;
  final Color badgeColor;
  final Color badgeTextColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
            decoration: BoxDecoration(
              color: badgeColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              badgeText,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: badgeTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyDestinationState extends StatelessWidget {
  const _EmptyDestinationState({
    required this.onlyFavorites,
    required this.onReset,
  });

  final bool onlyFavorites;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.ivoryBorder),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: AppColors.warmIvory,
              shape: BoxShape.circle,
            ),
            child: Icon(
              onlyFavorites
                  ? Icons.favorite_border_rounded
                  : Icons.search_off_rounded,
              size: 32,
              color: AppColors.warmCaramel,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            onlyFavorites
                ? 'Belum ada destinasi favorit'
                : 'Destinasi tidak ditemukan',
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: AppColors.deepEspresso,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            onlyFavorites
                ? 'Tekan ikon hati pada kartu wisata untuk menyimpannya di daftar favorit.'
                : 'Coba kata kunci lain seperti Bali, Bromo, Lombok, atau reset filter.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: onReset,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.deepEspresso,
              foregroundColor: AppColors.warmIvory,
            ),
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Tampilkan Semua'),
          ),
        ],
      ),
    );
  }
}
