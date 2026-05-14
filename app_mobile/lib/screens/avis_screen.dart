import 'package:flutter/material.dart';
import '../models/produit.dart';
import '../models/avis.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AvisScreen extends StatelessWidget {
  final Produit produit;
  const AvisScreen({super.key, required this.produit});

  @override
  Widget build(BuildContext context) {
    final api = ApiService();

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(
        child: FutureBuilder<List<Avis>>(
          future: api.getAvisByProduit(produit.id),
          builder: (context, snapshot) {
            return CustomScrollView(
              slivers: [
                // ── AppBar ───────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Row(
                      children: [
                        const BackBtn(),
                        const SizedBox(width: 14),
                        const Text('Avis clients',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textPrimary,
                          )),
                      ],
                    ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),

                // ── Carte produit ────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: _ProductHeader(produit: produit),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),

                // ── États ────────────────────────────────────────
                if (snapshot.connectionState == ConnectionState.waiting)
                  const SliverFillRemaining(child: AppLoader())
                else if (snapshot.hasError)
                  SliverFillRemaining(
                    child: ErrorDisplay(message: snapshot.error.toString()),
                  )
                else if (snapshot.data!.isEmpty)
                  const SliverFillRemaining(
                    child: _EmptyAvis(),
                  )
                else ...[
                  // ── Résumé note ──────────────────────────────
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: _RatingSummary(avisList: snapshot.data!),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),

                  // ── Titre ────────────────────────────────────
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SectionTitle(
                        title: 'Tous les avis',
                        badge: '${snapshot.data!.length}',
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 16)),

                  // ── Timeline avis ────────────────────────────
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) => _AvisTimelineItem(
                          avis: snapshot.data![index],
                          isLast: index == snapshot.data!.length - 1,
                        ),
                        childCount: snapshot.data!.length,
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 30)),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

// ── En-tête produit ───────────────────────────────────────────────────────────
class _ProductHeader extends StatelessWidget {
  final Produit produit;
  const _ProductHeader({required this.produit});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          Container(
            width: 56, height: 56,
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.primary.withOpacity(0.2)),
            ),
            child: const Icon(Icons.inventory_2_rounded,
                color: AppTheme.primary, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(produit.nom,
                  style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  )),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text('${produit.prix.toStringAsFixed(2)} €',
                      style: const TextStyle(
                        color: AppTheme.primary,
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      )),
                    const SizedBox(width: 10),
                    Pill(
                      label: 'Stock: ${produit.stock}',
                      color: produit.stock > 0
                          ? AppTheme.primary
                          : AppTheme.accent,
                      bg: produit.stock > 0
                          ? AppTheme.primary.withOpacity(0.1)
                          : AppTheme.accent.withOpacity(0.1),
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
}

// ── Résumé rating ─────────────────────────────────────────────────────────────
class _RatingSummary extends StatelessWidget {
  final List<Avis> avisList;
  const _RatingSummary({required this.avisList});

  @override
  Widget build(BuildContext context) {
    final moyenne = avisList.map((a) => a.note).reduce((a, b) => a + b) /
        avisList.length;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          // Score principal
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(moyenne.toStringAsFixed(1),
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.textPrimary,
                  height: 1,
                )),
              const SizedBox(height: 6),
              StarRow(note: moyenne.round(), size: 18),
              const SizedBox(height: 4),
              Text('${avisList.length} avis',
                style: const TextStyle(
                  color: AppTheme.textMuted,
                  fontSize: 12,
                )),
            ],
          ),

          const SizedBox(width: 20),

          // Barres par note
          Expanded(
            child: Column(
              children: List.generate(5, (i) {
                final note  = 5 - i;
                final count = avisList.where((a) => a.note == note).length;
                final ratio = count / avisList.length;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: [
                      Text('$note',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppTheme.textMuted,
                          fontWeight: FontWeight.w600,
                        )),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Stack(
                          children: [
                            Container(
                              height: 6,
                              decoration: BoxDecoration(
                                color: AppTheme.bgElevated,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                            FractionallySizedBox(
                              widthFactor: ratio,
                              child: Container(
                                height: 6,
                                decoration: BoxDecoration(
                                  color: AppTheme.gold,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 18,
                        child: Text('$count',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppTheme.textMuted,
                          )),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Item timeline avis ────────────────────────────────────────────────────────
class _AvisTimelineItem extends StatelessWidget {
  final Avis avis;
  final bool isLast;
  const _AvisTimelineItem({required this.avis, required this.isLast});

  Color get _noteColor {
    if (avis.note >= 4) return AppTheme.primary;
    if (avis.note == 3) return AppTheme.gold;
    return AppTheme.accent;
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Colonne timeline ──
          SizedBox(
            width: 40,
            child: Column(
              children: [
                // Point
                Container(
                  width: 12, height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _noteColor,
                    border: Border.all(
                        color: AppTheme.bgDark, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: _noteColor.withOpacity(0.4),
                        blurRadius: 6,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
                // Ligne verticale
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 1,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: AppTheme.border,
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // ── Carte avis ──
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.bgCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppTheme.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // En-tête: avatar + nom + badge
                  Row(
                    children: [
                      // Avatar
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(
                          color: _noteColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: _noteColor.withOpacity(0.3)),
                        ),
                        child: Center(
                          child: Text(
                            avis.auteur.isNotEmpty
                                ? avis.auteur[0].toUpperCase()
                                : '?',
                            style: TextStyle(
                              color: _noteColor,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(avis.auteur,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: AppTheme.textPrimary,
                              )),
                            const SizedBox(height: 3),
                            StarRow(note: avis.note, size: 12),
                          ],
                        ),
                      ),
                      // Badge note
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _noteColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: _noteColor.withOpacity(0.3)),
                        ),
                        child: Text('${avis.note}/5',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: _noteColor,
                          )),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  const Divider(color: AppTheme.border, height: 1),
                  const SizedBox(height: 10),

                  // Commentaire
                  Text(avis.commentaire,
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 13,
                      height: 1.6,
                    )),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Aucun avis ────────────────────────────────────────────────────────────────
class _EmptyAvis extends StatelessWidget {
  const _EmptyAvis();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.bgElevated,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.border),
              ),
              child: const Icon(Icons.rate_review_outlined,
                  size: 48, color: AppTheme.textMuted),
            ),
            const SizedBox(height: 20),
            const Text('Aucun avis pour ce produit',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              )),
            const SizedBox(height: 6),
            const Text('Soyez le premier à laisser un avis',
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.textSecondary,
              )),
          ],
        ),
      ),
    );
  }
}
