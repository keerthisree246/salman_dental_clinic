import 'package:flutter/material.dart';
import '../data/clinic_data.dart';
import '../theme/clinic_theme.dart';
import '../utils/link_opener.dart';
import '../widgets/clinic_navbar.dart';
import '../widgets/doctor_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/reviews_and_booking_section.dart';
import '../widgets/treatments_section.dart';

class ClinicHomePage extends StatefulWidget {
  const ClinicHomePage({super.key});

  @override
  State<ClinicHomePage> createState() => _ClinicHomePageState();
}

class _ClinicHomePageState extends State<ClinicHomePage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _scrollController = ScrollController();

  final _treatmentsKey = GlobalKey();
  final _doctorKey = GlobalKey();
  final _highlightsKey = GlobalKey();
  final _reviewsKey = GlobalKey();
  final _bookingKey = GlobalKey();

  bool _navElevated = false;
  String _selectedTreatment = clinicTreatments.first.title;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  void _handleScroll() {
    final shouldElevate = _scrollController.offset > 16;
    if (shouldElevate != _navElevated) {
      setState(() => _navElevated = shouldElevate);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(String section) {
    if (section == 'top') {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 550),
        curve: Curves.easeOutCubic,
      );
      return;
    }

    final keyMap = <String, GlobalKey>{
      'treatments': _treatmentsKey,
      'doctor': _doctorKey,
      'highlights': _highlightsKey,
      'reviews': _reviewsKey,
      'booking': _bookingKey,
    };

    final targetContext = keyMap[section]?.currentContext;
    if (targetContext != null) {
      Scrollable.ensureVisible(
        targetContext,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOutCubic,
        alignment: 0.02,
      );
    }
  }

  void _selectTreatmentAndBook(String treatmentTitle) {
    setState(() => _selectedTreatment = treatmentTitle);
    _scrollToSection('booking');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: ClinicColors.canvas,
      endDrawer: Drawer(
        backgroundColor: ClinicColors.canvas,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ClinicInfo.clinicName,
                  style: ClinicTypography.heading(24),
                ),
                Text(
                  ClinicInfo.locationShort,
                  style: ClinicTypography.body(
                    13,
                    color: ClinicColors.primary,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 24),
                const Divider(color: ClinicColors.border),
                const SizedBox(height: 12),
                _DrawerLink(
                  label: 'Treatments & Services',
                  onTap: () {
                    Navigator.pop(context);
                    _scrollToSection('treatments');
                  },
                ),
                _DrawerLink(
                  label: 'Meet Dr. Salma Mohammed',
                  onTap: () {
                    Navigator.pop(context);
                    _scrollToSection('doctor');
                  },
                ),
                _DrawerLink(
                  label: 'Why Choose Us',
                  onTap: () {
                    Navigator.pop(context);
                    _scrollToSection('highlights');
                  },
                ),
                _DrawerLink(
                  label: 'Patient Stories',
                  onTap: () {
                    Navigator.pop(context);
                    _scrollToSection('reviews');
                  },
                ),
                _DrawerLink(
                  label: 'Visit & Timings',
                  onTap: () {
                    Navigator.pop(context);
                    _scrollToSection('booking');
                  },
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _scrollToSection('booking');
                    },
                    child: const Text('Book Appointment'),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => openExternalUrl(ClinicInfo.practoUrl),
                    icon: const Icon(Icons.open_in_new_rounded, size: 16),
                    label: const Text('Open on Practo'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          ClinicNavbar(
            isElevated: _navElevated,
            onNavigate: _scrollToSection,
            onBookTap: () => _scrollToSection('booking'),
            onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(),
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  HeroSection(
                    onBookTap: () => _scrollToSection('booking'),
                    onExploreTreatments: () => _scrollToSection('treatments'),
                  ),
                  Container(
                    key: _treatmentsKey,
                    child: TreatmentsSection(
                      onSelectTreatment: _selectTreatmentAndBook,
                    ),
                  ),
                  DoctorAndHighlightsSection(
                    doctorKey: _doctorKey,
                    highlightsKey: _highlightsKey,
                    onBookTap: () => _scrollToSection('booking'),
                  ),
                  ReviewsAndBookingSection(
                    reviewsKey: _reviewsKey,
                    bookingKey: _bookingKey,
                    selectedTreatment: _selectedTreatment,
                    onTreatmentChanged: (val) =>
                        setState(() => _selectedTreatment = val),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DrawerLink extends StatelessWidget {
  const _DrawerLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        label,
        style: ClinicTypography.body(
          15.5,
          color: ClinicColors.ink,
          weight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: ClinicColors.inkSubtle,
      ),
      onTap: onTap,
    );
  }
}
