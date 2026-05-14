import 'package:flutter/material.dart';
import '../models/categorie.dart';
import '../models/produit.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'avis_screen.dart';

class ProduitsScreen extends StatefulWidget {
  final Categorie categorie;
  const ProduitsScreen({super.key, required this.categorie});

  @override
  State<ProduitsScreen> createState() => _ProduitsScreenState();
}

class _ProduitsScreenState extends State<ProduitsScreen> {
  bool _isGrid = true; // toggle grille / liste

  @override
  Widget build(BuildContext context) {
    final api   = ApiService();
    final colors = AppTheme.colorsFor(widget.categorie.nom);
    final color  = colors['primary']!;

    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(
        child: FutureBuilder<List<Produit>>(
          future: api.getProduitsByCategorie(widget.categorie.id),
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
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(widget.categorie.nom,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: AppTheme.textPrimary,
                                  letterSpacing: -0.5,
                                )),
                              if (snapshot.hasData)
                                Text(
                                  '${snapshot.data!.length} produit${snapshot.data!.length > 1 ? "s" : ""}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppTheme.textSecondary,
                                  )),
                            ],
                          ),
                        ),
                        // Toggle vue
                        GestureDetector(
                          onTap: () => setState(() => _isGrid = !_isGrid),
                          child: Container(
                            width: 40, height: 40,
                            decoration: BoxDecoration(
                              color: AppTheme.bgElevated,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: AppTheme.border),
                            ),
                            child: Icon(
                              _isGrid
                                  ? Icons.view_list_rounded
                                  : Icons.grid_view_rounded,
                              size: 18,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Bande colorée catégorie ──────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        gradient: LinearGradient(
                          colors: [color, color.withOpacity(0.2)],
                        ),
                      ),
                    ),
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
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.inventory_2_outlined,
                              size: 56, color: AppTheme.textMuted),
                          SizedBox(height: 12),
                          Text('Aucun produit disponible',
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 15,
                            )),
                        ],
                      ),
                    ),
                  )
                else ...[
                  // ── Vue grille ou liste ──────────────────────
                  if (_isGrid)
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      sliver: SliverGrid(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => _ProduitGridCard(
                            produit: snapshot.data![index],
                            color: color,
                          ),
                          childCount: snapshot.data!.length,
                        ),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.82,
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => _ProduitListCard(
                            produit: snapshot.data![index],
                            color: color,
                          ),
                          childCount: snapshot.data!.length,
                        ),
                      ),
                    ),

                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

// ── Card Grille ───────────────────────────────────────────────────────────────
class _ProduitGridCard extends StatelessWidget {
  final Produit produit;
  final Color color;
  const _ProduitGridCard({required this.produit, required this.color});

  @override
  Widget build(BuildContext context) {
    final inStock = produit.stock > 0;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => AvisScreen(produit: produit)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Zone image / icône
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: color.withOpacity(0.08),
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(18)),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(Icons.inventory_2_rounded,
                        color: color.withOpacity(0.6), size: 42)),
                  if (!inStock)
                    Positioned(
                      top: 8, right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppTheme.accent.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                              color: AppTheme.accent.withOpacity(0.4)),
                        ),
                        child: const Text('Rupture',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.accent,
                          )),
                      ),
                    ),
                ],
              ),
            ),
            // Infos
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(produit.nom,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                        height: 1.3,
                      )),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${produit.prix.toStringAsFixed(2)} €',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: color,
                          )),
                        if (inStock)
                          Text('×${produit.stock}',
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppTheme.textMuted,
                            )),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Card Liste ────────────────────────────────────────────────────────────────
class _ProduitListCard extends StatelessWidget {
  final Produit produit;
  final Color color;
  const _ProduitListCard({required this.produit, required this.color});

  @override
  Widget build(BuildContext context) {
    final inStock = produit.stock > 0;

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => AvisScreen(produit: produit)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.border),
        ),
        child: Row(
          children: [
            // Icône
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withOpacity(0.2)),
              ),
              child: Icon(Icons.inventory_2_rounded, color: color, size: 24),
            ),
            const SizedBox(width: 14),
            // Infos
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(produit.nom,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: AppTheme.textPrimary,
                    )),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text('${produit.prix.toStringAsFixed(2)} €',
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        )),
                      const SizedBox(width: 8),
                      Pill(
                        label: inStock
                            ? 'Stock: ${produit.stock}'
                            : 'Rupture',
                        color: inStock ? AppTheme.primary : AppTheme.accent,
                        bg: inStock
                            ? AppTheme.primary.withOpacity(0.1)
                            : AppTheme.accent.withOpacity(0.1),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Flèche
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.chevron_right_rounded,
                  color: color, size: 18),
            ),
          ],
        ),
      ),
    );
  }
}
