import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ayosalat/core/providers/dua_provider.dart';
import 'package:ayosalat/core/themes/app_typography.dart';
import 'package:ayosalat/data/models/dua.dart';
import 'package:ayosalat/l10n/app_localizations.dart';
import 'package:ayosalat/shared/widgets/islamic_card.dart';

/// Reusable Dua widgets

/// Category card widget (grid item)
class DuaCategoryCard extends StatelessWidget {
  final DuaCategory category;
  final VoidCallback onTap;

  const DuaCategoryCard({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IslamicCard(
      patternOpacity: 0.03,
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                category.icon,
                style: const TextStyle(fontSize: 32),
              ),
              const SizedBox(height: 8),
              Text(
                category.name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                category.nameAr,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.arabic(fontSize: 12),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  AppLocalizations.of(context).duaCountLabel(category.duaCount),
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Dua card widget (list item)
class DuaCard extends ConsumerWidget {
  final Dua dua;
  final VoidCallback onTap;

  const DuaCard({
    super.key,
    required this.dua,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isDuaFavoriteProvider(dua.id));

    return IslamicCard(
      patternOpacity: 0.02,
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with category and favorite button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      dua.category,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  isFavorite.when(
                    loading: () => const SizedBox(
                      width: 20,
                      height: 20,
                      child: Icon(Icons.favorite_border, size: 20),
                    ),
                    error: (err, stack) => const Icon(Icons.error, size: 20),
                    data: (fav) => DuaFavoriteButton(
                      duaId: dua.id,
                      isFavorite: fav,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Arabic text
              Text(
                dua.arabicText,
                style: AppTypography.arabic(fontSize: 18, fontWeight: FontWeight.w500),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.rtl,
              ),
              const SizedBox(height: 8),
              // English translation
              Text(
                dua.englishTranslation,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Favorite button widget
class DuaFavoriteButton extends ConsumerWidget {
  final String duaId;
  final bool isFavorite;

  const DuaFavoriteButton({
    super.key,
    required this.duaId,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      icon: Icon(
        isFavorite ? Icons.favorite : Icons.favorite_border,
        color: isFavorite ? Colors.red : null,
      ),
      onPressed: () async {
        await ref.read(toggleDuaFavoriteProvider(duaId).future);
      },
      tooltip: isFavorite ? AppLocalizations.of(context).duaRemoveFromFavorites : AppLocalizations.of(context).duaAddToFavorites,
    );
  }
}
