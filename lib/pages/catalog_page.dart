import 'package:flutter/material.dart';
import 'package:tugas_week_1_2/data/catalog_data.dart';
import 'package:tugas_week_1_2/models/catalog_model.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  static const Color _bgPaper = Color(0xFFF6F3EE);
  static const Color _surfaceWhite = Color(0xFFFFFFFF);
  static const Color _borderLine = Color(0xFFE3DDD3);
  static const Color _inkPrimary = Color(0xFF1F1D1A);
  static const Color _inkSecondary = Color(0xFF666056);
  static const Color _accentTerracotta = Color(0xFF8C4327);

  @override
  Widget build(BuildContext context) {
    final int totalItems = countTotalItems(favoriteCatalogItems);
    final double averageRating = calculateAverageRating(favoriteCatalogItems);
    final int averagePrice = calculateAveragePrice(favoriteCatalogItems);

    return Scaffold(
      backgroundColor: _bgPaper,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeaderCard(storeProfile, catalogCopy),
              const SizedBox(height: 16),
              _buildStatsBar(
                totalItems: totalItems,
                averageRating: averageRating,
                averagePrice: averagePrice,
                copy: catalogCopy,
              ),
              const SizedBox(height: 24),
              _buildSectionHeading(catalogCopy),
              const SizedBox(height: 12),
              for (final item in favoriteCatalogItems)
                _buildCatalogCard(item, catalogCopy),
              const SizedBox(height: 12),
              _buildPrimaryActionButton(catalogCopy),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard(StoreProfile profile, CatalogCopy copy) {
    return Container(
      decoration: BoxDecoration(
        color: _surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _borderLine),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.asset(
              profile.bannerAsset,
              height: 184,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Expanded(
                      child: Text(
                        profile.storeName,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.6,
                          color: _inkPrimary,
                          height: 1.15,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.storefront_outlined,
                          size: 14,
                          color: _inkSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${copy.establishedPrefix} ${profile.establishedYear}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: _inkSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  profile.tagline,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: _accentTerracotta,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.place_outlined,
                      size: 15,
                      color: _inkSecondary,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        profile.location,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: _inkSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                if (profile.bio != null) ...[
                  const SizedBox(height: 14),
                  Container(height: 1, color: _borderLine),
                  const SizedBox(height: 12),
                  Text(
                    profile.bio!,
                    style: const TextStyle(
                      fontSize: 13.5,
                      height: 1.5,
                      color: _inkSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsBar({
    required int totalItems,
    required double averageRating,
    required int averagePrice,
    required CatalogCopy copy,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      decoration: BoxDecoration(
        color: _surfaceWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _borderLine),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: _buildStatColumn(
              value: '$totalItems',
              label: copy.statItemsLabel,
            ),
          ),
          Container(width: 1, height: 36, color: _borderLine),
          Expanded(
            child: _buildStatColumn(
              value: formatRating(averageRating),
              label: copy.statRatingLabel,
              prefixIcon: Icons.star_rounded,
            ),
          ),
          Container(width: 1, height: 36, color: _borderLine),
          Expanded(
            child: _buildStatColumn(
              value: formatRupiah(averagePrice),
              label: copy.statAvgPriceLabel,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn({
    required String value,
    required String label,
    IconData? prefixIcon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (prefixIcon != null) ...[
                  Icon(prefixIcon, size: 17, color: _accentTerracotta),
                  const SizedBox(width: 3),
                ],
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.3,
                    color: _inkPrimary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: _inkSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeading(CatalogCopy copy) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          copy.listSectionTitle,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
            color: _inkPrimary,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          copy.listSectionNote,
          style: const TextStyle(
            fontSize: 13,
            color: _inkSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildCatalogCard(CatalogItem item, CatalogCopy copy) {
    final CategoryStyle? category = categoryStyles[item.categoryKey];
    final String categoryLabel = category?.label ?? copy.defaultCategoryLabel;
    final IconData categoryIcon = category?.icon ?? Icons.bookmark_outline;
    final Color categoryAccent = category?.accentColor ?? _inkPrimary;
    final Color categorySurface =
        category?.surfaceColor ?? const Color(0xFFEEECE7);

    final String recommendationText = getRecommendationLabel(item.rating);
    final Color recommendationColor = getRecommendationColor(item.rating);
    final String stockText = getStockLabel(item.stock);
    final Color stockColor = getStockColor(item.stock);
    final String noteText = item.tastingNote ?? copy.fallbackTastingNote;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _surfaceWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _borderLine),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: categorySurface,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              categoryIcon,
              color: categoryAccent,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        categoryLabel.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.7,
                          color: categoryAccent,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.star_rounded,
                          size: 14,
                          color: recommendationColor,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          formatRating(item.rating),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: recommendationColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                    color: _inkPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.shortInfo,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: _inkSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  noteText,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: Color(0xFF575148),
                  ),
                ),
                const SizedBox(height: 12),
                Container(height: 1, color: const Color(0xFFF0ECE4)),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            formatRupiah(item.price),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: _inkPrimary,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                recommendationText,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: recommendationColor,
                                ),
                              ),
                              Text(
                                copy.metaSeparator,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: _inkSecondary,
                                ),
                              ),
                              Text(
                                stockText,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: stockColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton(
                      onPressed: () => debugPrint(
                        '[${item.id}] ${item.title} (${formatRupiah(item.price)}) dipilih.',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _inkPrimary,
                        side: const BorderSide(color: _borderLine),
                        backgroundColor: _bgPaper,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        item.actionLabel,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryActionButton(CatalogCopy copy) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => debugPrint(copy.primaryActionLog),
        style: ElevatedButton.styleFrom(
          backgroundColor: _inkPrimary,
          foregroundColor: _bgPaper,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.shopping_bag_outlined, size: 18),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                copy.primaryActionLabel,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
