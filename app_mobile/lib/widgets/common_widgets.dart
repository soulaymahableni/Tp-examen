import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ── Bouton retour ──────────────────────────────────────────────────────────
class BackBtn extends StatelessWidget {
  const BackBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(
          color: AppTheme.bgElevated,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.border),
        ),
        child: const Icon(Icons.arrow_back_ios_new_rounded,
            size: 16, color: AppTheme.textPrimary),
      ),
    );
  }
}

// ── Loader centré ──────────────────────────────────────────────────────────
class AppLoader extends StatelessWidget {
  const AppLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        color: AppTheme.primary,
        strokeWidth: 2,
      ),
    );
  }
}

// ── Étoiles ────────────────────────────────────────────────────────────────
class StarRow extends StatelessWidget {
  final int note;
  final double size;
  const StarRow({super.key, required this.note, this.size = 14});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) => Icon(
        i < note ? Icons.star_rounded : Icons.star_outline_rounded,
        color: AppTheme.gold,
        size: size,
      )),
    );
  }
}

// ── Badge pill ──────────────────────────────────────────────────────────────
class Pill extends StatelessWidget {
  final String label;
  final Color color;
  final Color bg;
  const Pill({super.key, required this.label, required this.color, required this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(label,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
    );
  }
}

// ── Divider stylé ──────────────────────────────────────────────────────────
class GlowDivider extends StatelessWidget {
  final Color color;
  const GlowDivider({super.key, this.color = AppTheme.primary});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.transparent, color.withOpacity(0.4), Colors.transparent],
        ),
      ),
    );
  }
}

// ── Section titre ──────────────────────────────────────────────────────────
class SectionTitle extends StatelessWidget {
  final String title;
  final String? badge;
  const SectionTitle({super.key, required this.title, this.badge});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3, height: 18,
          decoration: BoxDecoration(
            color: AppTheme.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 10),
        Text(title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          )),
        if (badge != null) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(badge!,
              style: const TextStyle(
                fontSize: 11, fontWeight: FontWeight.w700,
                color: AppTheme.primary,
              )),
          ),
        ],
      ],
    );
  }
}

// ── Erreur widget ──────────────────────────────────────────────────────────
class ErrorDisplay extends StatelessWidget {
  final String message;
  const ErrorDisplay({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppTheme.accent.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.accent.withOpacity(0.3)),
              ),
              child: const Icon(Icons.cloud_off_rounded,
                  color: AppTheme.accent, size: 40),
            ),
            const SizedBox(height: 20),
            const Text('Connexion impossible',
              style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              )),
            const SizedBox(height: 8),
            Text(message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.textSecondary, fontSize: 13)),
          ],
        ),
      ),
    );
  }
}
