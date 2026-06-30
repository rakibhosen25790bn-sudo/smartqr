import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:smart_qr_app/main.dart';

void main() {
  testWidgets('SmartQr app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: SmartQrApp(),
      ),
    );

    expect(find.text('SmartQr'), findsOneWidget);
    expect(find.byIcon(Icons.qr_code_2), findsOneWidget);
  });
}
