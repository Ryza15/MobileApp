import 'package:material_ui/material_ui.dart';

/// Kategori wisata domestik Indonesia.
enum DestinationCategory {
  all('Semua', Icons.explore_rounded),
  beach('Pantai & Laut', Icons.waves_rounded),
  mountain('Gunung & Alam', Icons.landscape_rounded),
  culture('Budaya & Kota', Icons.temple_hindu_rounded);

  const DestinationCategory(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Model data destinasi wisata Indonesia.
class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.city,
    required this.province,
    required this.island,
    required this.category,
    required this.imageAsset,
    required this.rating,
    required this.reviewCount,
    required this.estimatedBudget,
    required this.recommendedDuration,
    required this.bestSeason,
    required this.description,
    required this.highlights,
    this.isPopular = false,
  });

  final String id;
  final String name;
  final String city;
  final String province;
  final String island;
  final DestinationCategory category;
  final String imageAsset;
  final double rating;
  final int reviewCount;
  final String estimatedBudget;
  final String recommendedDuration;
  final String bestSeason;
  final String description;
  final List<String> highlights;
  final bool isPopular;

  String get fullLocation => '$city, $province';
}
