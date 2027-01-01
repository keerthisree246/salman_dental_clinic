import 'package:flutter/material.dart';
import 'pages/clinic_home_page.dart';
import 'theme/clinic_theme.dart';

void main() {
  runApp(const SalmasDentalClinicApp());
}

class SalmasDentalClinicApp extends StatelessWidget {
  const SalmasDentalClinicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Dr. Salma's Dental Clinic — Benz Circle, Vijayawada",
      debugShowCheckedModeBanner: false,
      theme: buildClinicTheme(),
      home: const ClinicHomePage(),
    );
  }
}
