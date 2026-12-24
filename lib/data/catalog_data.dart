import 'package:flutter/material.dart';
import 'package:tugas_week_1_2/models/catalog_model.dart';

const StoreProfile storeProfile = StoreProfile(
  storeName: 'Kedai Sela',
  tagline: 'Seduh Manual & Roti Panggang Harian',
  location: 'Bandung • 07.00–20.00',
  establishedYear: 2022,
  bannerAsset: 'assets/images/kedai_banner.jpg',
  bio:
      'Setiap pagi kami menyeduh kopi single-origin pilihan dan memanggang roti mentega hangat dalam jumlah terbatas.',
);

const CatalogCopy catalogCopy = CatalogCopy(
  appTitle: 'Kedai Sela — Katalog Favorit',
  establishedPrefix: 'Sejak',
  statItemsLabel: 'Menu Kurasi',
  statRatingLabel: 'Rata-rata Rating',
  statAvgPriceLabel: 'Rata-rata Harga',
  listSectionTitle: 'Pilihan Favorit Pekan Ini',
  listSectionNote: 'Disajikan segar sesuai ketersediaan harian',
  primaryActionLabel: 'Pesan Paket Kurasi Hari Ini',
  primaryActionLog: 'Tombol utama ditekan: Membuka pesanan paket kurasi Kedai Sela.',
  fallbackTastingNote:
      'Racikan kopi lembut dengan manis gula aren yang pas untuk diminum kapan saja.',
  defaultCategoryLabel: 'Menu',
  metaSeparator: ' • ',
);

const Map<String, CategoryStyle> categoryStyles = {
  'filter': CategoryStyle(
    label: 'Filter Brew',
    icon: Icons.coffee_outlined,
    accentColor: Color(0xFF8C4327),
    surfaceColor: Color(0xFFF5EAE4),
  ),
  'pastry': CategoryStyle(
    label: 'Pastry',
    icon: Icons.bakery_dining_outlined,
    accentColor: Color(0xFF7D5A2B),
    surfaceColor: Color(0xFFF4EFE4),
  ),
  'espresso': CategoryStyle(
    label: 'Espresso',
    icon: Icons.local_cafe_outlined,
    accentColor: Color(0xFF3E5242),
    surfaceColor: Color(0xFFEAF0EB),
  ),
  'beans': CategoryStyle(
    label: 'Biji Kopi',
    icon: Icons.inventory_2_outlined,
    accentColor: Color(0xFF4B4740),
    surfaceColor: Color(0xFFEEECE7),
  ),
};

const List<CatalogItem> favoriteCatalogItems = [
  CatalogItem(
    id: 'item-01',
    title: 'V60 Gayo Pantan Musara',
    categoryKey: 'filter',
    shortInfo: 'Seduh manual 220 ml • Sangrai ringan',
    price: 34000,
    rating: 4.9,
    stock: 12,
    actionLabel: 'Detail',
    tastingNote:
        'Rasa cerah dengan sentuhan jeruk manis dan aroma teh melati yang ringan di akhir.',
  ),
  CatalogItem(
    id: 'item-02',
    title: 'Butter Croissant Sela',
    categoryKey: 'pastry',
    shortInfo: 'Dipanggang pagi • Mentega Prancis',
    price: 28000,
    rating: 4.8,
    stock: 4,
    actionLabel: 'Detail',
    tastingNote:
        'Kulit luarnya renyah berlapis dengan bagian dalam yang lembut dan harum mentega.',
  ),
  CatalogItem(
    id: 'item-03',
    title: 'Es Kopi Susu Gula Aren',
    categoryKey: 'espresso',
    shortInfo: 'Espresso house blend • Susu segar atau oat',
    price: 26000,
    rating: 4.6,
    stock: 18,
    actionLabel: 'Detail',
    tastingNote: null,
  ),
  CatalogItem(
    id: 'item-04',
    title: 'Biji Kopi Toraja Sapan 200g',
    categoryKey: 'beans',
    shortInfo: 'Kemasan 200 gram • Sangrai sedang',
    price: 92000,
    rating: 4.4,
    stock: 7,
    actionLabel: 'Detail',
    tastingNote:
        'Cocok diseduh di rumah dengan rasa cokelat hitam, sedikit rempah hangat, dan bodi seimbang.',
  ),
];

// Arrow functions
int countTotalItems(List<CatalogItem> items) => items.length;

String formatRating(double rating) => rating.toStringAsFixed(1);

// Regular functions with return values & arithmetic operations
double calculateAverageRating(List<CatalogItem> items) {
  if (items.isEmpty) {
    return 0.0;
  }
  double totalRating = 0.0;
  for (final item in items) {
    totalRating += item.rating;
  }
  return totalRating / items.length;
}

int calculateAveragePrice(List<CatalogItem> items) {
  if (items.isEmpty) {
    return 0;
  }
  int totalPrice = 0;
  for (final item in items) {
    totalPrice += item.price;
  }
  return totalPrice ~/ items.length;
}

String formatRupiah(int amount) {
  final digits = amount.toString();
  final buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    final reversedIndex = digits.length - i;
    buffer.write(digits[i]);
    if (reversedIndex > 1 && reversedIndex % 3 == 1) {
      buffer.write('.');
    }
  }
  return 'Rp${buffer.toString()}';
}

// Branching & comparison operators for status labels and flat semantic colors
String getRecommendationLabel(double rating) {
  if (rating >= 4.8) {
    return 'Favorit Kurator';
  } else if (rating >= 4.6) {
    return 'Populer';
  } else {
    return 'Pilihan Harian';
  }
}

Color getRecommendationColor(double rating) {
  if (rating >= 4.8) {
    return const Color(0xFF8C4327);
  } else if (rating >= 4.6) {
    return const Color(0xFF3E5242);
  } else {
    return const Color(0xFF6B655B);
  }
}

String getStockLabel(int stock) {
  if (stock == 0) {
    return 'Habis';
  } else if (stock <= 5) {
    return 'Sisa $stock';
  } else {
    return 'Tersedia';
  }
}

Color getStockColor(int stock) {
  if (stock == 0) {
    return const Color(0xFFA13A2F);
  } else if (stock <= 5) {
    return const Color(0xFF9A5B13);
  } else {
    return const Color(0xFF3E5242);
  }
}
