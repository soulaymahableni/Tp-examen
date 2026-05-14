import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Text('Explorer',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textPrimary,
                  letterSpacing: -0.8,
                )),
              const SizedBox(height: 6),
              const Text('Découvrez toutes nos offres',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.textSecondary,
                )),
              const SizedBox(height: 32),

              // Grille features
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 1.1,
                  children: const [
                    _FeatureCard(
                      icon: Icons.local_fire_department_rounded,
                      label: 'Tendances',
                      color: AppTheme.accent,
                    ),
                    _FeatureCard(
                      icon: Icons.star_rounded,
                      label: 'Top Notés',
                      color: AppTheme.gold,
                    ),
                    _FeatureCard(
                      icon: Icons.new_releases_rounded,
                      label: 'Nouveautés',
                      color: AppTheme.primary,
                    ),
                    _FeatureCard(
                      icon: Icons.local_offer_rounded,
                      label: 'Promotions',
                      color: AppTheme.secondary,
                    ),
                  ],
                ),
              ),

              // Bannière coming soon
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.bgCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppTheme.primary.withOpacity(0.3)),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.rocket_launch_rounded,
                        color: AppTheme.primary, size: 36),
                    const SizedBox(height: 10),
                    const Text('Plus de fonctionnalités bientôt',
                      style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      )),
                    const SizedBox(height: 4),
                    const Text('En cours de développement',
                      style: TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 12,
                      )),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _FeatureCard({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.border),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -15, bottom: -15,
            child: Container(
              width: 70, height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(0.06),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: color.withOpacity(0.2)),
                  ),
                  child: Icon(icon, color: color, size: 22),
                ),
                const Spacer(),
                Text(label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: AppTheme.textPrimary,
                  )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
