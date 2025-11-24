import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onCtaPressed;
  final int ctaCount;

  const HeroSection({
    required this.onCtaPressed,
    required this.ctaCount,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDarkMode = theme.brightness == Brightness.dark;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 1024;
        final isTablet = constraints.maxWidth >= 600;
        final isWide = isTablet || isDesktop;

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDarkMode
                  ? [
                      colorScheme.surface.withOpacity(0.9),
                      colorScheme.surfaceVariant.withOpacity(0.4),
                    ]
                  : [
                      colorScheme.primaryContainer.withOpacity(0.2),
                      colorScheme.surfaceVariant.withOpacity(0.1),
                    ],
            ),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 60 : isTablet ? 40 : 24,
            vertical: isDesktop ? 100 : isTablet ? 60 : 40,
          ),
          child: _buildContent(context, isWide, isDesktop),
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, bool isWide, bool isDesktop) {
    if (isWide) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Texte principal dans Expanded pour éviter l'overflow
          Expanded(
            flex: isDesktop ? 2 : 1,
            child: _buildTextContent(context, isDesktop),
          ),
          SizedBox(width: isDesktop ? 80 : 48),
          // Image dans Flexible pour s'adapter
          Flexible(
            flex: 1,
            child: _buildHeroImage(context, isDesktop),
          ),
        ],
      );
    } else {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildTextContent(context, false),
          const SizedBox(height: 40),
          _buildHeroImage(context, false),
        ],
      );
    }
  }

  Widget _buildTextContent(BuildContext context, bool isLarge) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Badge "Nouveau"
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star_rounded, size: 16, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              Flexible( // Texte flexible pour éviter overflow
                child: Text(
                  'SOLUTION INNOVANTE',
                  style: textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),

        // Titre principal
        Text(
          'L\'excellence opérationnelle\nsimplifiée',
          style: isLarge
              ? textTheme.displayLarge?.copyWith(
                  height: 1.1,
                  fontWeight: FontWeight.w800,
                )
              : textTheme.displayMedium?.copyWith(
                  height: 1.2,
                  fontWeight: FontWeight.w800,
                ),
        ),
        const SizedBox(height: 24),

        // Sous-titre
        Text(
          'Découvrez notre suite complète d\'outils conçue pour optimiser vos processus, '
          'automatiser les tâches répétitives et libérer votre potentiel créatif.',
          style: textTheme.bodyLarge?.copyWith(
            color: theme.colorScheme.onSurface.withOpacity(0.8),
            height: 1.6,
          ),
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 40),

        // Boutons CTA
        _buildCtaButtons(context, isLarge),
        const SizedBox(height: 32),

        // Statistiques
        SingleChildScrollView( // Rendre les stats scrollables si overflow
          scrollDirection: Axis.horizontal,
          child: _buildStats(context),
        ),
      ],
    );
  }

  Widget _buildCtaButtons(BuildContext context, bool isLarge) {
    return Wrap(
      spacing: 16,
      runSpacing: 12,
      children: [
        ElevatedButton(
          onPressed: onCtaPressed,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: isLarge ? 36 : 28, vertical: isLarge ? 20 : 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Démarrer gratuitement',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_rounded, size: 20),
            ],
          ),
        ),
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: isLarge ? 36 : 28, vertical: isLarge ? 20 : 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            side: BorderSide(color: Theme.of(context).colorScheme.primary),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.play_circle_rounded, size: 20),
              const SizedBox(width: 8),
              Text(
                'Voir la démo',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStats(BuildContext context) {
    return Row(
      children: [
        _buildStatItem(context, '10K+', 'Entreprises', Icons.business_rounded),
        const SizedBox(width: 32),
        _buildStatItem(context, '98%', 'Satisfaction', Icons.sentiment_very_satisfied_rounded),
        const SizedBox(width: 32),
        _buildStatItem(context, '24/7', 'Support', Icons.support_agent_rounded),
      ],
    );
  }

  Widget _buildStatItem(BuildContext context, String value, String label, IconData icon) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: theme.colorScheme.primary),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.primary,
              ),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroImage(BuildContext context, bool isLarge) {
    return Container(
      width: isLarge ? 500 : 300,
      height: isLarge ? 400 : 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: _getBoxShadows(Theme.of(context).brightness),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Theme.of(context).colorScheme.primary.withOpacity(0.1),
                Theme.of(context).colorScheme.secondary.withOpacity(0.1),
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -20,
                right: -20,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Center(
                child: Container(
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.dashboard_customize_rounded,
                    size: isLarge ? 80 : 50,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static List<BoxShadow> _getBoxShadows(Brightness brightness) {
    return brightness == Brightness.light
        ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ]
        : [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ];
  }
}
