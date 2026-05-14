import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    // Avatar
                    Container(
                      width: 84, height: 84,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [AppTheme.primary, AppTheme.secondary],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(
                            color: AppTheme.bgDark, width: 3),
                      ),
                      child: const Icon(Icons.person_rounded,
                          color: Colors.white, size: 42),
                    ),
                    const SizedBox(height: 14),
                    const Text('Utilisateur',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textPrimary,
                      )),
                    const SizedBox(height: 4),
                    const Text('utilisateur@email.com',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.textSecondary,
                      )),
                    const SizedBox(height: 28),

                    // Stats
                    Row(
                      children: [
                        _StatBox(
                          value: '0',
                          label: 'Commandes',
                          color: AppTheme.primary,
                        ),
                        const SizedBox(width: 12),
                        _StatBox(
                          value: '0',
                          label: 'Avis donnés',
                          color: AppTheme.gold,
                        ),
                        const SizedBox(width: 12),
                        _StatBox(
                          value: '0',
                          label: 'Favoris',
                          color: AppTheme.accent,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Menu items
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const _MenuSection(title: 'Compte'),
                  _MenuItem(
                    icon: Icons.person_outline_rounded,
                    label: 'Mon profil',
                    color: AppTheme.primary,
                    onTap: () {},
                  ),
                  _MenuItem(
                    icon: Icons.shopping_bag_outlined,
                    label: 'Mes commandes',
                    color: AppTheme.secondary,
                    onTap: () {},
                  ),
                  _MenuItem(
                    icon: Icons.favorite_outline_rounded,
                    label: 'Mes favoris',
                    color: AppTheme.accent,
                    onTap: () {},
                  ),
                  const SizedBox(height: 16),
                  const _MenuSection(title: 'Application'),
                  _MenuItem(
                    icon: Icons.notifications_outlined,
                    label: 'Notifications',
                    color: AppTheme.gold,
                    onTap: () {},
                  ),
                  _MenuItem(
                    icon: Icons.help_outline_rounded,
                    label: 'Aide & Support',
                    color: AppTheme.textSecondary,
                    onTap: () {},
                  ),
                  const SizedBox(height: 30),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _StatBox({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.border),
        ),
        child: Column(
          children: [
            Text(value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: color,
              )),
            const SizedBox(height: 4),
            Text(label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                color: AppTheme.textMuted,
              )),
          ],
        ),
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  final String title;
  const _MenuSection({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(title,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppTheme.textMuted,
          letterSpacing: 1,
        )),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.border),
        ),
        child: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                )),
            ),
            const Icon(Icons.chevron_right_rounded,
                size: 18, color: AppTheme.textMuted),
          ],
        ),
      ),
    );
  }
}
