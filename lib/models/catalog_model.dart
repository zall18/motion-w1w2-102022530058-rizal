import 'package:flutter/material.dart';

class StoreProfile {
  const StoreProfile({
    required this.storeName,
    required this.tagline,
    required this.location,
    required this.establishedYear,
    required this.bannerAsset,
    this.bio,
  });

  final String storeName;
  final String tagline;
  final String location;
  final int establishedYear;
  final String bannerAsset;
  final String? bio;
}

class CategoryStyle {
  const CategoryStyle({
    required this.label,
    required this.icon,
    required this.accentColor,
    required this.surfaceColor,
  });

  final String label;
  final IconData icon;
  final Color accentColor;
  final Color surfaceColor;
}

class CatalogItem {
  const CatalogItem({
    required this.id,
    required this.title,
    required this.categoryKey,
    required this.shortInfo,
    required this.price,
    required this.rating,
    required this.stock,
    required this.actionLabel,
    this.tastingNote,
  });

  final String id;
  final String title;
  final String categoryKey;
  final String shortInfo;
  final int price;
  final double rating;
  final int stock;
  final String actionLabel;
  final String? tastingNote;
}

class CatalogCopy {
  const CatalogCopy({
    required this.appTitle,
    required this.establishedPrefix,
    required this.statItemsLabel,
    required this.statRatingLabel,
    required this.statAvgPriceLabel,
    required this.listSectionTitle,
    required this.listSectionNote,
    required this.primaryActionLabel,
    required this.primaryActionLog,
    required this.fallbackTastingNote,
    required this.defaultCategoryLabel,
    required this.metaSeparator,
  });

  final String appTitle;
  final String establishedPrefix;
  final String statItemsLabel;
  final String statRatingLabel;
  final String statAvgPriceLabel;
  final String listSectionTitle;
  final String listSectionNote;
  final String primaryActionLabel;
  final String primaryActionLog;
  final String fallbackTastingNote;
  final String defaultCategoryLabel;
  final String metaSeparator;
}
