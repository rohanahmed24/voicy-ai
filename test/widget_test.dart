import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voicy_ai/main.dart';

void main() {
  testWidgets('VoicyApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const VoicyApp());
    await tester.pumpAndSettle();
    // App should render without throwing
  });
}
