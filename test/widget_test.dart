import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:appli2/main.dart';

void main() {
  testWidgets('Homepage has a title', (WidgetTester tester) async {
    // Notez que j'ai retiré le 'const' devant MaterialApp car HomePage n'est plus constant.
    await tester.pumpWidget(MaterialApp(
      home: AppTheme(),
    ));

    // Vérifie que le texte "WhatsApp" est présent.
    expect(find.text('WhatsApp'), findsOneWidget);
  });
}