import 'package:flutter/material.dart';

class CtaSection extends StatelessWidget {
  final int count;
  final void Function(String) onTextChanged;
  final String liveText;

  const CtaSection({
    required this.count,
    required this.onTextChanged,
    required this.liveText,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDarkMode = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDarkMode
              ? [
                  colorScheme.surfaceVariant.withOpacity(0.8),
                  colorScheme.surfaceVariant.withOpacity(0.4),
                ]
              : [
                  colorScheme.primaryContainer.withOpacity(0.3),
                  colorScheme.surfaceVariant.withOpacity(0.1),
                ],
        ),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 768;
          return Column(
            children: [
              if (isWide)
                _buildDesktopLayout(context, theme, colorScheme)
              else
                _buildMobileLayout(context, theme, colorScheme),
              const SizedBox(height: 60),
              _buildFooter(context, theme),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 2, child: _buildContent(context, theme, colorScheme)),
        const SizedBox(width: 80),
        Expanded(flex: 1, child: _buildStatsPanel(context, theme)),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return Column(
      children: [
        _buildContent(context, theme, colorScheme),
        const SizedBox(height: 40),
        _buildStatsPanel(context, theme),
      ],
    );
  }

  Widget _buildContent(BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: colorScheme.primary.withOpacity(0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.lock_open_rounded, size: 16, color: colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                'ESSAI GRATUIT - 30 JOURS',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Titre principal
        Text(
          'Prêt à révolutionner\nvotre workflow ?',
          style: theme.textTheme.displayMedium?.copyWith(
            fontWeight: FontWeight.w800,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 20),

        // Sous-titre
        Text(
          'Rejoignez plus de 10 000 professionnels qui ont déjà transformé '
          'leur productivité. Essai de 30 jours, sans engagement.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colorScheme.onSurface.withOpacity(0.8),
            height: 1.6,
          ),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 40),

        // Formulaire
        _buildSignupForm(context, theme, colorScheme),
        const SizedBox(height: 20),

        // Garantie
        _buildTrustIndicators(context, theme),
      ],
    );
  }

  Widget _buildSignupForm(BuildContext context, ThemeData theme, ColorScheme colorScheme) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: _getBoxShadows(theme.brightness),
          ),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: onTextChanged,
                    decoration: InputDecoration(
                      hintText: 'votre.email@exemple.com',
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                      hintStyle: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurface.withOpacity(0.4),
                      ),
                      prefixIcon: Icon(Icons.email_rounded, color: colorScheme.primary),
                    ),
                    style: theme.textTheme.bodyMedium,
                    keyboardType: TextInputType.emailAddress,
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Commencer",
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: colorScheme.onPrimary.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          count.toString(),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colorScheme.onPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        // Texte en direct
        if (liveText.isNotEmpty) ...[
          const SizedBox(height: 16),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: colorScheme.primary.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colorScheme.primary.withOpacity(0.1)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle_rounded, size: 18, color: colorScheme.primary),
                const SizedBox(width: 12),
                Text(
                  'Saisie en cours : $liveText',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTrustIndicators(BuildContext context, ThemeData theme) {
    return Wrap(
      spacing: 24,
      runSpacing: 12,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.verified_user_rounded, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Sécurité garantie',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cancel_rounded, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Annulation à tout moment',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.support_agent_rounded, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'Support 24/7',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatsPanel(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: _getBoxShadows(theme.brightness),
      ),
      child: Column(
        children: [
          _buildStatItem(context, 'Inscriptions aujourd\'hui', count.toString(), Icons.people_alt_rounded),
          const SizedBox(height: 20),
          _buildStatItem(context, 'Satisfaction client', '98%', Icons.sentiment_very_satisfied_rounded),
          const SizedBox(height: 20),
          _buildStatItem(context, 'Temps de réponse', '< 2h', Icons.schedule_rounded),
        ],
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String label, String value, IconData icon) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 22, color: theme.colorScheme.primary),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: theme.colorScheme.primary,
                  )),
              const SizedBox(height: 4),
              Text(label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFooter(BuildContext context, ThemeData theme) {
    return Column(
      children: [
        const Divider(),
        const SizedBox(height: 32),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 600;
            return isWide ? _buildDesktopFooter(context, theme) : _buildMobileFooter(context, theme);
          },
        ),
      ],
    );
  }

  Widget _buildDesktopFooter(BuildContext context, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCopyright(context),
        _buildSocialLinks(context),
      ],
    );
  }

  Widget _buildMobileFooter(BuildContext context, ThemeData theme) {
    return Column(
      children: [
        _buildSocialLinks(context),
        const SizedBox(height: 20),
        _buildCopyright(context),
      ],
    );
  }

  Widget _buildCopyright(BuildContext context) {
    return Text(
      '© ${DateTime.now().year} ProSuite. Tous droits réservés.',
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          ),
    );
  }

  Widget _buildSocialLinks(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.facebook, color: Theme.of(context).colorScheme.primary),
          tooltip: 'Facebook',
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.link, color: Theme.of(context).colorScheme.primary),
          tooltip: 'LinkedIn',
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.chat, color: Theme.of(context).colorScheme.primary),
          tooltip: 'Twitter',
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.email, color: Theme.of(context).colorScheme.primary),
          tooltip: 'Email',
        ),
      ],
    );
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
}