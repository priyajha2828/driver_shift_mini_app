import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:driver_shift_app/main.dart';

void main() {
  testWidgets('app builds', (WidgetTester tester) async {
    await tester.pumpWidget(const DriverShiftApp());
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}