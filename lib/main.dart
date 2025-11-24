import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/hero_section.dart';
import 'widgets/features_section.dart';
import 'widgets/cta_section.dart';

void main() {
  runApp(const LandingApp());
}

class LandingApp extends StatefulWidget {
  const LandingApp({Key? key}) : super(key: key);

  @override
  State<LandingApp> createState() => _LandingAppState();
}

class _LandingAppState extends State<LandingApp> {
  bool _isDarkMode = false;

  void _toggleTheme(bool value) => setState(() => _isDarkMode = value);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Professional Suite',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: HomePage(
        onToggleTheme: _toggleTheme,
        isDarkMode: _isDarkMode,
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  final void Function(bool) onToggleTheme;
  final bool isDarkMode;

  const HomePage({
    required this.onToggleTheme,
    required this.isDarkMode,
    Key? key,
  }) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _ctaCounter = 0;
  String _userInputText = '';
  final ScrollController _scrollController = ScrollController();

  void _handleCtaPressed() => setState(() => _ctaCounter++);
  void _handleTextChanged(String value) => setState(() => _userInputText = value);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary,
                  Theme.of(context).colorScheme.secondary,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.rocket_launch_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            'PROSUITE',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 20,
              color: Theme.of(context).colorScheme.onSurface,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
      centerTitle: false,
      elevation: 0,
      backgroundColor: Theme.of(context).colorScheme.surface,
      actions: [_buildThemeToggle()],
    );
  }

  Widget _buildThemeToggle() {
    return Container(
      margin: const EdgeInsets.only(right: 20),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.light_mode_rounded,
            size: 18,
            color: widget.isDarkMode ? Colors.grey : Colors.amber.shade700,
          ),
          const SizedBox(width: 8),
          Switch(
            value: widget.isDarkMode,
            onChanged: widget.onToggleTheme,
            activeColor: Theme.of(context).colorScheme.primary,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.dark_mode_rounded,
            size: 18,
            color: widget.isDarkMode ? Colors.blue.shade300 : Colors.grey,
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return SafeArea(
      child: SingleChildScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            HeroSection(
              onCtaPressed: _handleCtaPressed,
              ctaCount: _ctaCounter,
            ),
            const SizedBox(height: 20),
            const FeaturesSection(),
            const SizedBox(height: 20),
            CtaSection(
              count: _ctaCounter,
              onTextChanged: _handleTextChanged,
              liveText: _userInputText,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return FloatingActionButton(
      onPressed: () => _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      ),
      backgroundColor: Theme.of(context).colorScheme.primary,
      foregroundColor: Theme.of(context).colorScheme.onPrimary,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: const Icon(Icons.arrow_upward_rounded, size: 22),
    );
  }
}