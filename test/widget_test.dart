import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:landing_widgets/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const LandingApp());

    // Vérifie que l'AppBar existe
    expect(find.text('Produit - Landing'), findsOneWidget);

    // Exemple : vérifier le switch de thème
    expect(find.byType(Switch), findsOneWidget);

    // Pour tester le compteur CTA dans HeroSection,
    // tu peux simuler un tap sur le bouton correspondant
    // await tester.tap(find.byType(ElevatedButton));
    // await tester.pump();
    // expect(find.text('1'), findsOneWidget);
  });
}
