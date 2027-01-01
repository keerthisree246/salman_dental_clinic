import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:salman_dental_clinic/main.dart';

void main() {
  testWidgets('Dr. Salma Dental Clinic webpage renders key sections',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1440, 1024);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SalmasDentalClinicApp());
    await tester.pumpAndSettle();

    expect(find.text("Dr. Salma's Dental Clinic"), findsWidgets);
    expect(
      find.text('Gentle, Precision Dental Care in the Heart of Vijayawada.'),
      findsOneWidget,
    );
    expect(find.text('Dr. Salma Mohammed'), findsOneWidget);
    expect(find.text('Impacted Tooth Extraction'), findsWidgets);
    expect(find.text('Request Appointment'), findsOneWidget);

    // Test interactive treatment category filtering
    await tester.ensureVisible(find.text('Surgical & Implants'));
    await tester.tap(find.text('Surgical & Implants'));
    await tester.pumpAndSettle();

    expect(find.text('Impacted Tooth Extraction'), findsWidgets);
    expect(find.text('Artificial Teeth & Implants'), findsOneWidget);
  });
}
