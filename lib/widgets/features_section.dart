import 'package:flutter/material.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Column(
        children: [
          _buildHeader(context),
          const SizedBox(height: 60),
          _buildFeaturesGrid(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.flash_on_rounded, size: 18, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  'FONCTIONNALITÉS AVANCÉES',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'Des outils puissants pour\nvotre réussite',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: 600,
            child: Text(
              'Découvrez notre suite complète d\'outils conçus par des experts '
              'pour optimiser votre workflow et maximiser votre productivité.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    height: 1.6,
                  ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesGrid(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final int columns = _calculateColumns(constraints.maxWidth);
        final double horizontalPadding = _calculatePadding(constraints.maxWidth);

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: _features.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              childAspectRatio: _getAspectRatio(constraints.maxWidth),
            ),
            itemBuilder: (context, index) {
              return _buildFeatureCard(context, _features[index], index);
            },
          ),
        );
      },
    );
  }

  Widget _buildFeatureCard(BuildContext context, Feature feature, int index) {
    final ThemeData theme = Theme.of(context);

    return AnimatedContainer(
      duration: Duration(milliseconds: 300 + (index * 100)),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: theme.colorScheme.surface,
        boxShadow: _getBoxShadows(theme.brightness),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _showFeatureDetails(context, feature),
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Icon avec fond
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: feature.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    feature.icon,
                    color: feature.color,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 24),
                // Titre
                Text(
                  feature.title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12),
                // Description
                Expanded(
                  child: Text(
                    feature.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.7),
                      height: 1.6,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Lien "En savoir plus"
                Row(
                  children: [
                    Text(
                      'Découvrir',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: feature.color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 18,
                      color: feature.color,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  int _calculateColumns(double width) {
    if (width < 600) return 1;
    if (width < 900) return 2;
    if (width < 1200) return 3;
    return 4;
  }

  double _calculatePadding(double width) {
    if (width < 600) return 24;
    if (width < 900) return 32;
    return 48;
  }

  double _getAspectRatio(double width) {
    if (width < 600) return 1.3;
    if (width < 900) return 1.1;
    return 1.0;
  }

  // CORRECTION : Ajout de la méthode getBoxShadows locale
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

  void _showFeatureDetails(BuildContext context, Feature feature) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: feature.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(feature.icon, color: feature.color),
            ),
            const SizedBox(width: 12),
            Text(feature.title),
          ],
        ),
        content: Text(feature.description),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }
}

class Feature {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const Feature({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });
}

final List<Feature> _features = [
  Feature(
    icon: Icons.bolt_rounded,
    title: 'Performance extrême',
    description: 'Chargement ultra-rapide avec optimisation avancée et temps de réponse inférieurs à 100ms.',
    color: Colors.amber.shade700,
  ),
  Feature(
    icon: Icons.security_rounded,
    title: 'Sécurité renforcée',
    description: 'Protection des données avec chiffrement de bout en bout et authentification multi-facteurs.',
    color: Colors.green.shade700,
  ),
  Feature(
    icon: Icons.phone_iphone_rounded,
    title: 'Design adaptatif',
    description: 'Expérience utilisateur optimisée sur tous les appareils, du mobile au desktop.',
    color: Colors.blue.shade700,
  ),
  Feature(
    icon: Icons.auto_awesome_rounded,
    title: 'Intelligence artificielle',
    description: 'Algorithmes intelligents qui s\'adaptent à vos besoins et anticipent vos actions.',
    color: Colors.purple.shade700,
  ),
  Feature(
    icon: Icons.palette_rounded,
    title: 'Personnalisation',
    description: 'Interface entièrement personnalisable avec thèmes light et dark et paramètres avancés.',
    color: Colors.pink.shade700,
  ),
  Feature(
    icon: Icons.accessible_forward_rounded,
    title: 'Accessibilité',
    description: 'Conforme aux normes d\'accessibilité avec support des lecteurs d\'écran et navigation au clavier.',
    color: Colors.orange.shade700,
  ),
  Feature(
    icon: Icons.sync_rounded,
    title: 'Synchronisation',
    description: 'Synchronisation en temps réel sur tous vos appareils avec historique illimité.',
    color: Colors.cyan.shade700,
  ),
  Feature(
    icon: Icons.analytics_rounded,
    title: 'Analytique avancée',
    description: 'Tableaux de bord détaillés avec métriques en temps réel et rapports personnalisables.',
    color: Colors.indigo.shade700,
  ),
];