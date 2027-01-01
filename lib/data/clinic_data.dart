import 'package:flutter/material.dart';

class ClinicInfo {
  static const String clinicName = "Dr. Salma's Dental Clinic";
  static const String doctorName = 'Dr. Salma Mohammed';
  static const String doctorDegree = 'BDS • Dental Surgeon';
  static const String almaMater = 'Sibar Institute of Dental Sciences';
  static const String experienceLabel = '17+ Years Clinical Experience';
  static const String locationShort = 'Benz Circle, Vijayawada';
  static const String fullAddress =
      'APIIC-LIG-36, APIIC Colony Road, Autonagar Colony (Near Prithi House), Benz Circle, Vijayawada, Andhra Pradesh';
  static const String phoneDisplay = '+91 70750 58205';
  static const String phoneHref = 'tel:+917075058205';
  static const String consultationFee = '₹50';
  static const String hoursSummary = 'Mon – Sat: 9:00 AM – 9:00 PM';
  static const String sundayNote = 'Sun: 9:00 AM – 9:00 PM (Call to confirm)';
  static const String practoUrl =
      'https://www.practo.com/vijayawada/clinic/dr-salma-s-dental-clinic-benz-circle';
  static const String mapsUrl =
      'https://www.google.com/maps/search/?api=1&query=Dr+Salma+Dental+Clinic+Benz+Circle+Vijayawada';
}

enum TreatmentCategory {
  all('All Treatments'),
  preventive('General & Preventive'),
  cosmetic('Cosmetic & Braces'),
  surgical('Surgical & Implants');

  const TreatmentCategory(this.label);
  final String label;
}

class DentalTreatment {
  const DentalTreatment({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.category,
    required this.icon,
    required this.careNote,
  });

  final String title;
  final String subtitle;
  final String description;
  final TreatmentCategory category;
  final IconData icon;
  final String careNote;
}

class ClinicHighlight {
  const ClinicHighlight({
    required this.title,
    required this.description,
    required this.icon,
    required this.metric,
  });

  final String title;
  final String description;
  final IconData icon;
  final String metric;
}

class PatientReview {
  const PatientReview({
    required this.author,
    required this.treatment,
    required this.quote,
    required this.rating,
  });

  final String author;
  final String treatment;
  final String quote;
  final int rating;
}

const List<DentalTreatment> clinicTreatments = [
  DentalTreatment(
    title: 'Impacted Tooth Extraction',
    subtitle: 'Gentle Wisdom Tooth Removal',
    description:
        'Precision surgical and non-surgical extraction of impacted or painful wisdom teeth with thorough local anesthesia and calm post-operative guidance.',
    category: TreatmentCategory.surgical,
    icon: Icons.healing_outlined,
    careNote: 'Painless protocol',
  ),
  DentalTreatment(
    title: 'Artificial Teeth & Implants',
    subtitle: 'Natural-Looking Restoration',
    description:
        'Durable dental implants, crowns, bridges, and custom-fitted dentures designed to restore chewing comfort and a confident, natural smile.',
    category: TreatmentCategory.surgical,
    icon: Icons.auto_awesome_outlined,
    careNote: 'Custom shade-matched',
  ),
  DentalTreatment(
    title: 'Dental Braces & Orthodontics',
    subtitle: 'Alignment for Teens & Adults',
    description:
        'Structured orthodontic care and braces fixing to correct crowding, spacing, and bite alignment with steady, monitored progress visits.',
    category: TreatmentCategory.cosmetic,
    icon: Icons.grid_on_rounded,
    careNote: 'Personalized plan',
  ),
  DentalTreatment(
    title: 'Dental Fillings & Restorations',
    subtitle: 'Tooth-Colored Cavity Care',
    description:
        'Conservative removal of decay followed by strong composite restorations that blend seamlessly with your natural enamel.',
    category: TreatmentCategory.preventive,
    icon: Icons.shield_outlined,
    careNote: 'Single-visit care',
  ),
  DentalTreatment(
    title: 'Teeth Reshaping & Cleanings',
    subtitle: 'Scaling, Polishing & Contouring',
    description:
        'Ultrasonic scaling, stain removal, and subtle enamel reshaping to keep gums healthy and refresh the symmetry of your smile.',
    category: TreatmentCategory.cosmetic,
    icon: Icons.clean_hands_outlined,
    careNote: 'Preventive wellness',
  ),
  DentalTreatment(
    title: 'Routine Checkups & Consultations',
    subtitle: 'Preventive Family Dentistry',
    description:
        'Unhurried oral examinations, clear diagnostic explanations, and honest treatment roadmaps for children, adults, and seniors.',
    category: TreatmentCategory.preventive,
    icon: Icons.medical_information_outlined,
    careNote: '₹50 consultation',
  ),
];

const List<ClinicHighlight> clinicHighlights = [
  ClinicHighlight(
    title: 'Extended Evening Hours',
    description:
        'Open 9:00 AM to 9:00 PM so working professionals, students, and families can visit without taking time off.',
    icon: Icons.schedule_rounded,
    metric: '9 AM – 9 PM',
  ),
  ClinicHighlight(
    title: 'Accessible Consultation',
    description:
        'Transparent, patient-first care starting with an approachable ₹50 consultation and clear upfront treatment options.',
    icon: Icons.verified_outlined,
    metric: '₹50 Fee',
  ),
  ClinicHighlight(
    title: '17+ Years of Expertise',
    description:
        'Led by Dr. Salma Mohammed (BDS, Sibar Institute of Dental Sciences) with over a decade and a half of clinical practice.',
    icon: Icons.workspace_premium_outlined,
    metric: '17+ Years',
  ),
  ClinicHighlight(
    title: 'Prime Benz Circle Access',
    description:
        'Conveniently situated at APIIC Colony Road near Prithi House, easily reachable from Benz Circle & Autonagar.',
    icon: Icons.location_on_outlined,
    metric: 'Benz Circle',
  ),
];

const List<PatientReview> patientReviews = [
  PatientReview(
    author: 'Lakshmi Narayana R.',
    treatment: 'Wisdom Tooth Extraction',
    quote:
        'I was anxious about my impacted wisdom tooth, but Dr. Salma explained every step patiently and the extraction was remarkably smooth and comfortable.',
    rating: 5,
  ),
  PatientReview(
    author: 'Sravani K.',
    treatment: 'Dental Braces & Checkup',
    quote:
        'Being open until 9 PM makes follow-up visits so easy after office hours. The clinic near Benz Circle is spotless and the care feels genuinely personal.',
    rating: 5,
  ),
  PatientReview(
    author: 'Mohammed Irfan',
    treatment: 'Dental Fillings & Scaling',
    quote:
        'Honest advice without pushing unnecessary procedures. Very reasonable consultation fee and thorough cleaning—our whole family now visits here.',
    rating: 5,
  ),
];

const List<String> appointmentTimeSlots = [
  '09:30 AM',
  '11:00 AM',
  '12:30 PM',
  '04:00 PM',
  '05:30 PM',
  '07:00 PM',
  '08:00 PM',
];
