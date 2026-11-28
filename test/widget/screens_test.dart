import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:factory_monitering/features/auth/presentation/pages/login_screen.dart';
import 'package:factory_monitering/features/dashboard/presentation/pages/dashboard_screen.dart';

void main() {
  testWidgets('LoginScreen renders header and form controls correctly', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    expect(find.text('FACTORY'), findsOneWidget);
    expect(find.text('MONITORING'), findsOneWidget);
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Please sign in to continue'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('LOGIN'), findsOneWidget);
    expect(find.text('Use Employee ID'), findsOneWidget);
  });

  testWidgets('DashboardScreen renders key metrics and sections', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(const MaterialApp(home: DashboardScreen()));

    expect(find.text('DASHBOARD'), findsOneWidget);
    expect(find.text('Overall Equipment Effectiveness'), findsOneWidget);
    expect(find.text('Production'), findsOneWidget);
    expect(find.text('Stock Levels'), findsOneWidget);
    expect(find.text('Energy Consumption'), findsOneWidget);
  });
}
