import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:disneyplus_styled_landing/main.dart';

void main() {
  testWidgets('Landing renderiza elementos clave', (WidgetTester tester) async {
    await tester.pumpWidget(const DisneyPlusStyleApp());

    // AppBar action
    expect(find.text('INICIAR SESIÓN'), findsOneWidget);

    // Hero “logo” textual
    expect(find.text('Disney+'), findsOneWidget);

    // CTA buttons
    expect(find.text('SUSCRÍBETE AHORA'), findsOneWidget);
    expect(find.text('MÁS INFORMACIÓN'), findsOneWidget);

    // Sección de catálogo (título)
    expect(find.text('Lo más popular'), findsOneWidget);

    // Footer
    expect(find.textContaining('Demo UI inspirada'), findsOneWidget);
  });
}
