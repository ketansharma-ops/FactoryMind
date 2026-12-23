import 'package:factorymind/widgets/fm_brand_mark.dart';
import 'package:factorymind/widgets/fm_components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('FactoryMind brand mark and status tag render crisply', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Row(
            children: [
              FmBrandMark(size: 40),
              FmStatusTag(label: 'healthy', statusKey: 'healthy'),
              SizedBox(width: 180, child: FmKpiBlock(label: 'Health', value: '94%')),
            ],
          ),
        ),
      ),
    );
    expect(find.text('HEALTHY'), findsOneWidget);
    expect(find.text('94%'), findsOneWidget);
  });
}
