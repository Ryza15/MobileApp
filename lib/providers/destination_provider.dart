import 'package:flutter/foundation.dart';
import '../data/dummy_destinations.dart';
import '../models/destination.dart';

/// Mengelola state pencarian, filter kategori, dan daftar wisata favorit.
class DestinationProvider extends ChangeNotifier {
  final List<Destination> _allDestinations = dummyDestinations;
  final Set<String> _favoriteIds = {'raja-ampat', 'labuan-bajo'};

  String _searchQuery = '';
  DestinationCategory _selectedCategory = DestinationCategory.all;
  bool _onlyFavorites = false;

  String get searchQuery => _searchQuery;
  DestinationCategory get selectedCategory => _selectedCategory;
  bool get onlyFavorites => _onlyFavorites;
  int get favoriteCount => _favoriteIds.length;
  int get totalDestinations => _allDestinations.length;

  List<Destination> get popularDestinations =>
      _allDestinations.where((item) => item.isPopular).toList();

  List<Destination> get filteredDestinations {
    final normalizedQuery = _searchQuery.trim().toLowerCase();

    return _allDestinations.where((item) {
      if (_onlyFavorites && !_favoriteIds.contains(item.id)) {
        return false;
      }

      if (_selectedCategory != DestinationCategory.all &&
          item.category != _selectedCategory) {
        return false;
      }

      if (normalizedQuery.isEmpty) {
        return true;
      }

      return item.name.toLowerCase().contains(normalizedQuery) ||
          item.city.toLowerCase().contains(normalizedQuery) ||
          item.province.toLowerCase().contains(normalizedQuery) ||
          item.island.toLowerCase().contains(normalizedQuery);
    }).toList();
  }

  bool isFavorite(String id) => _favoriteIds.contains(id);

  void toggleFavorite(String id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void setCategory(DestinationCategory category) {
    if (_selectedCategory == category && !_onlyFavorites) return;
    _selectedCategory = category;
    _onlyFavorites = false;
    notifyListeners();
  }

  void toggleOnlyFavorites() {
    _onlyFavorites = !_onlyFavorites;
    notifyListeners();
  }

  void resetFilters() {
    _searchQuery = '';
    _selectedCategory = DestinationCategory.all;
    _onlyFavorites = false;
    notifyListeners();
  }
}
