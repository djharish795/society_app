import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:newbig/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SocietyManageApp());

    // Verify that our app builds without crashing
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
