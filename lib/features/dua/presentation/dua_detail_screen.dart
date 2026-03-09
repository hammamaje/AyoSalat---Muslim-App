import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ayosalat/core/providers/dua_provider.dart';
import 'package:ayosalat/core/themes/app_typography.dart';
import 'package:ayosalat/features/dua/presentation/widgets/dua_widgets.dart';
import 'package:ayosalat/l10n/app_localizations.dart';
import 'package:ayosalat/shared/widgets/islamic_card.dart';
import 'package:share_plus/share_plus.dart';

/// Screen showing all duas in a specific category
class DuaCategoryListScreen extends ConsumerWidget {
  final String categoryId;
  final String categoryName;

  const DuaCategoryListScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final duasAsync = ref.watch(duaByCategoryProvider(categoryId));

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        centerTitle: true,
        elevation: 0,
      ),
      body: duasAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (duas) {
          if (duas.isEmpty) {
            return Center(child: Text(AppLocalizations.of(context).duaNoCategoryItems));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: duas.length,
            itemBuilder: (context, index) {
              final dua = duas[index];
              return DuaCard(
                dua: dua,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => DuaDetailScreen(dua: dua),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

/// Detailed view of a single dua
class DuaDetailScreen extends ConsumerWidget {
  final dynamic dua;

  const DuaDetailScreen({super.key, required this.dua});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(isDuaFavoriteProvider(dua.id));

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context).duaDetails),
        centerTitle: true,
        elevation: 0,
        actions: [
          isFavorite.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(16.0),
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
            error: (err, stack) => const Padding(
              padding: EdgeInsets.all(16.0),
              child: Icon(Icons.error),
            ),
            data: (fav) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: DuaFavoriteButton(
                duaId: dua.id,
                isFavorite: fav,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Category badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                dua.category,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            const SizedBox(height: 24),

            // Arabic text (main)
            IslamicCard(
              showBorder: true,
              elevation: 2,
              child: Text(
                dua.arabicText,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: AppTypography.arabic(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Transliteration
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context).duaTransliteration,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    dua.transliteration,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // English translation
            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context).duaEnglishTranslation,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      dua.englishTranslation,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Indonesian translation
            Card(
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppLocalizations.of(context).duaIndonesianTranslation,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      dua.indonesianTranslation,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),

            // Origin if available
            if (dua.origin != null) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.source),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context).duaSource,
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                          Text(
                            dua.origin!,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 40),

            // Share button
            ElevatedButton.icon(
              onPressed: () {
                final text = '${dua.arabicText}\n\n'
                    '${dua.transliteration}\n\n'
                    '${dua.indonesianTranslation}\n\n'
                    '— ${dua.category} (via AyoSalat)';
                SharePlus.instance.share(ShareParams(text: text));
              },
              icon: const Icon(Icons.share),
              label: Text(AppLocalizations.of(context).duaShare),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
