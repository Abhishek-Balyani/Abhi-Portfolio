import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_web/main.dart';

void main() {
  testWidgets('HomePage desktop view renders successfully', (WidgetTester tester) async {
    // Set test surface size to Desktop width (1440x900)
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 500));

    // Verify desktop navbar and hero title
    expect(find.text('Abhishek Balyani'), findsAtLeast(1));
    expect(find.text('View Projects'), findsAtLeast(1));
    expect(find.text('About'), findsOneWidget);
    expect(find.text('Projects'), findsOneWidget);
  });

  testWidgets('HomePage mobile view renders without overflow (360px)', (WidgetTester tester) async {
    // Set test surface size to Mobile width (360x740)
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(milliseconds: 500));

    // Verify mobile hamburger menu icon exists
    expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
    expect(find.text('Abhishek Balyani'), findsAtLeast(1));
  });
}
