import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../data/clinic_data.dart';
import '../theme/clinic_theme.dart';
import '../utils/link_opener.dart';

class ReviewsAndBookingSection extends StatefulWidget {
  const ReviewsAndBookingSection({
    super.key,
    required this.reviewsKey,
    required this.bookingKey,
    required this.selectedTreatment,
    required this.onTreatmentChanged,
  });

  final GlobalKey reviewsKey;
  final GlobalKey bookingKey;
  final String selectedTreatment;
  final ValueChanged<String> onTreatmentChanged;

  @override
  State<ReviewsAndBookingSection> createState() =>
      _ReviewsAndBookingSectionState();
}

class _ReviewsAndBookingSectionState extends State<ReviewsAndBookingSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedSlot = appointmentTimeSlots[1];
  String _selectedDay = 'Today';
  bool _submitted = false;

  static const _dayOptions = ['Today', 'Tomorrow', 'This Weekend'];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submitBooking() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitted = true);
  }

  void _resetForm() {
    setState(() {
      _submitted = false;
      _nameController.clear();
      _phoneController.clear();
      _notesController.clear();
    });
  }

  Future<void> _copyAddress(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: ClinicInfo.fullAddress));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Clinic address copied to clipboard'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 960;
    final isTablet = width >= 640;

    return Column(
      children: [
        // Reviews Section
        Container(
          key: widget.reviewsKey,
          width: double.infinity,
          color: ClinicColors.surfaceWarm,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1220),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 28 : 16,
                  vertical: isTablet ? 76 : 52,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'PATIENT STORIES',
                                style: ClinicTypography.eyebrow(),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'What Our Patients Appreciate Most',
                                style: ClinicTypography.heading(
                                  isTablet ? 38 : 30,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isTablet)
                          TextButton.icon(
                            onPressed: () =>
                                openExternalUrl(ClinicInfo.practoUrl),
                            icon: const Icon(Icons.open_in_new_rounded, size: 16),
                            label: const Text('Read more on Practo'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final columns = constraints.maxWidth >= 900
                            ? 3
                            : constraints.maxWidth >= 600
                                ? 2
                                : 1;
                        const gap = 22.0;
                        final cardWidth =
                            (constraints.maxWidth - gap * (columns - 1)) /
                                columns;

                        return Wrap(
                          spacing: gap,
                          runSpacing: gap,
                          children: patientReviews.map((review) {
                            return SizedBox(
                              width: cardWidth,
                              child: Container(
                                padding: const EdgeInsets.all(26),
                                decoration: BoxDecoration(
                                  color: ClinicColors.surface,
                                  borderRadius: BorderRadius.circular(22),
                                  border:
                                      Border.all(color: ClinicColors.border),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: List.generate(
                                        review.rating,
                                        (_) => const Icon(
                                          Icons.star_rounded,
                                          size: 18,
                                          color: ClinicColors.accent,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    Text(
                                      '“${review.quote}”',
                                      style: ClinicTypography.body(
                                        14.5,
                                        color: ClinicColors.ink,
                                        height: 1.65,
                                      ),
                                    ),
                                    const SizedBox(height: 18),
                                    const Divider(color: ClinicColors.border),
                                    const SizedBox(height: 12),
                                    Text(
                                      review.author,
                                      style: ClinicTypography.body(
                                        14,
                                        color: ClinicColors.ink,
                                        weight: FontWeight.w700,
                                        height: 1.2,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      review.treatment,
                                      style: ClinicTypography.body(
                                        12.5,
                                        color: ClinicColors.primary,
                                        weight: FontWeight.w600,
                                        height: 1.2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Booking & Clinic Location Section
        Container(
          key: widget.bookingKey,
          width: double.infinity,
          color: ClinicColors.canvas,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1220),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 28 : 16,
                  vertical: isTablet ? 84 : 56,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BOOK AN APPOINTMENT',
                      style: ClinicTypography.eyebrow(),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Visit Dr. Salma\'s Dental Clinic at Benz Circle',
                      style: ClinicTypography.heading(isTablet ? 40 : 30),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Request a convenient slot below or book directly via Practo. Consultation fee: ${ClinicInfo.consultationFee}.',
                      style: ClinicTypography.body(15.5),
                    ),
                    const SizedBox(height: 36),
                    if (isDesktop)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 12, child: _buildBookingCard()),
                          const SizedBox(width: 32),
                          Expanded(
                            flex: 9,
                            child: _buildLocationCard(context),
                          ),
                        ],
                      )
                    else
                      Column(
                        children: [
                          _buildBookingCard(),
                          const SizedBox(height: 28),
                          _buildLocationCard(context),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Footer
        Container(
          width: double.infinity,
          color: ClinicColors.ink,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1220),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 28 : 16,
                  vertical: 42,
                ),
                child: Column(
                  children: [
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      runSpacing: 24,
                      spacing: 32,
                      children: [
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 420),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ClinicInfo.clinicName,
                                style: ClinicTypography.heading(
                                  24,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                ClinicInfo.fullAddress,
                                style: ClinicTypography.body(
                                  13.5,
                                  color: Colors.white.withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CLINIC TIMINGS',
                              style: ClinicTypography.eyebrow(
                                color: ClinicColors.accent,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              ClinicInfo.hoursSummary,
                              style: ClinicTypography.body(
                                13.5,
                                color: Colors.white,
                                weight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              ClinicInfo.sundayNote,
                              style: ClinicTypography.body(
                                13,
                                color: Colors.white.withValues(alpha: 0.65),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CONNECT',
                              style: ClinicTypography.eyebrow(
                                color: ClinicColors.accent,
                              ),
                            ),
                            const SizedBox(height: 8),
                            InkWell(
                              onTap: () =>
                                  openExternalUrl(ClinicInfo.phoneHref),
                              child: Text(
                                ClinicInfo.phoneDisplay,
                                style: ClinicTypography.body(
                                  14,
                                  color: Colors.white,
                                  weight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            InkWell(
                              onTap: () =>
                                  openExternalUrl(ClinicInfo.practoUrl),
                              child: Text(
                                'Practo Clinic Profile ↗',
                                style: ClinicTypography.body(
                                  13.5,
                                  color: ClinicColors.accent,
                                  weight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Divider(color: Colors.white.withValues(alpha: 0.12)),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            '© ${DateTime.now().year} ${ClinicInfo.clinicName}, Benz Circle, Vijayawada.',
                            style: ClinicTypography.body(
                              12.5,
                              color: Colors.white.withValues(alpha: 0.55),
                            ),
                          ),
                        ),
                        Text(
                          'Lead Dentist: ${ClinicInfo.doctorName}, BDS',
                          style: ClinicTypography.body(
                            12.5,
                            color: Colors.white.withValues(alpha: 0.55),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBookingCard() {
    final treatmentNames = clinicTreatments.map((t) => t.title).toList();
    final dropdownValue = treatmentNames.contains(widget.selectedTreatment)
        ? widget.selectedTreatment
        : treatmentNames.first;

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: ClinicColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ClinicColors.border),
        boxShadow: [
          BoxShadow(
            color: ClinicColors.ink.withValues(alpha: 0.04),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: _submitted
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: ClinicColors.primarySoft,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.check_circle_rounded,
                    color: ClinicColors.primary,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Appointment Request Received',
                  style: ClinicTypography.heading(28),
                ),
                const SizedBox(height: 10),
                Text(
                  'Thank you, ${_nameController.text.trim()}. Your preferred visit for $dropdownValue ($_selectedDay at $_selectedSlot) has been noted. For immediate confirmation, please call ${ClinicInfo.phoneDisplay} or confirm directly on Practo.',
                  style: ClinicTypography.body(14.5),
                ),
                const SizedBox(height: 22),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => openExternalUrl(ClinicInfo.practoUrl),
                      icon: const Icon(Icons.open_in_new_rounded, size: 17),
                      label: const Text('Confirm on Practo'),
                    ),
                    OutlinedButton(
                      onPressed: _resetForm,
                      child: const Text('Book Another Slot'),
                    ),
                  ],
                ),
              ],
            )
          : Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Request a Clinic Slot',
                    style: ClinicTypography.heading(26),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Choose your preferred treatment and time between 9:00 AM and 9:00 PM.',
                    style: ClinicTypography.body(14),
                  ),
                  const SizedBox(height: 22),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final sideBySide = constraints.maxWidth >= 520;
                      if (sideBySide) {
                        return Row(
                          children: [
                            Expanded(child: _buildNameField()),
                            const SizedBox(width: 14),
                            Expanded(child: _buildPhoneField()),
                          ],
                        );
                      }
                      return Column(
                        children: [
                          _buildNameField(),
                          const SizedBox(height: 14),
                          _buildPhoneField(),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: dropdownValue,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Treatment / Reason for Visit',
                      prefixIcon: Icon(Icons.medical_services_outlined),
                    ),
                    items: treatmentNames
                        .map(
                          (title) => DropdownMenuItem(
                            value: title,
                            child: Text(
                              title,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        widget.onTreatmentChanged(value);
                      }
                    },
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Preferred Day',
                    style: ClinicTypography.body(
                      13,
                      color: ClinicColors.ink,
                      weight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _dayOptions.map((day) {
                      final selected = _selectedDay == day;
                      return ChoiceChip(
                        label: Text(day),
                        selected: selected,
                        showCheckmark: false,
                        onSelected: (_) => setState(() => _selectedDay = day),
                        selectedColor: ClinicColors.primary,
                        backgroundColor: ClinicColors.canvas,
                        labelStyle: ClinicTypography.body(
                          13,
                          color: selected ? Colors.white : ClinicColors.inkMuted,
                          weight: FontWeight.w600,
                          height: 1.2,
                        ),
                        side: BorderSide(
                          color: selected
                              ? ClinicColors.primary
                              : ClinicColors.border,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Preferred Time Slot',
                    style: ClinicTypography.body(
                      13,
                      color: ClinicColors.ink,
                      weight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: appointmentTimeSlots.map((slot) {
                      final selected = _selectedSlot == slot;
                      return ChoiceChip(
                        label: Text(slot),
                        selected: selected,
                        showCheckmark: false,
                        onSelected: (_) => setState(() => _selectedSlot = slot),
                        selectedColor: ClinicColors.primary,
                        backgroundColor: ClinicColors.canvas,
                        labelStyle: ClinicTypography.body(
                          12.5,
                          color: selected ? Colors.white : ClinicColors.inkMuted,
                          weight: FontWeight.w600,
                          height: 1.2,
                        ),
                        side: BorderSide(
                          color: selected
                              ? ClinicColors.primary
                              : ClinicColors.border,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _notesController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Symptoms or Notes (Optional)',
                      hintText:
                          'e.g., Tooth sensitivity, wisdom tooth pain, routine checkup',
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _submitBooking,
                      icon: const Icon(Icons.event_available_outlined, size: 18),
                      label: const Text('Request Appointment'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildNameField() {
    return TextFormField(
      controller: _nameController,
      decoration: const InputDecoration(
        labelText: 'Patient Name',
        hintText: 'Full name',
        prefixIcon: Icon(Icons.person_outline_rounded),
      ),
      validator: (val) =>
          (val == null || val.trim().isEmpty) ? 'Please enter your name' : null,
    );
  }

  Widget _buildPhoneField() {
    return TextFormField(
      controller: _phoneController,
      keyboardType: TextInputType.phone,
      decoration: const InputDecoration(
        labelText: 'Phone Number',
        hintText: '+91 98XXX XXXXX',
        prefixIcon: Icon(Icons.phone_outlined),
      ),
      validator: (val) => (val == null || val.trim().length < 8)
          ? 'Enter a valid phone number'
          : null,
    );
  }

  Widget _buildLocationCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: ClinicColors.surfaceTint,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: ClinicColors.borderTeal),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('CLINIC DETAILS', style: ClinicTypography.eyebrow()),
          const SizedBox(height: 10),
          Text(
            ClinicInfo.clinicName,
            style: ClinicTypography.heading(26),
          ),
          const SizedBox(height: 20),
          _InfoTile(
            icon: Icons.location_on_outlined,
            title: 'Address',
            body: ClinicInfo.fullAddress,
          ),
          const SizedBox(height: 16),
          _InfoTile(
            icon: Icons.schedule_rounded,
            title: 'Opening Hours',
            body: '${ClinicInfo.hoursSummary}\n${ClinicInfo.sundayNote}',
          ),
          const SizedBox(height: 16),
          _InfoTile(
            icon: Icons.phone_in_talk_outlined,
            title: 'Phone & Consultation',
            body:
                '${ClinicInfo.phoneDisplay}\nConsultation Fee: ${ClinicInfo.consultationFee} (approx.)',
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                onPressed: () => openExternalUrl(ClinicInfo.mapsUrl),
                icon: const Icon(Icons.directions_outlined, size: 18),
                label: const Text('Get Directions'),
              ),
              OutlinedButton.icon(
                onPressed: () => _copyAddress(context),
                icon: const Icon(Icons.copy_rounded, size: 16),
                label: const Text('Copy Address'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          InkWell(
            onTap: () => openExternalUrl(ClinicInfo.practoUrl),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: ClinicColors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: ClinicColors.border),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.verified_rounded,
                    color: ClinicColors.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Book online via Practo Verified Clinic Page',
                      style: ClinicTypography.body(
                        13.5,
                        color: ClinicColors.ink,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_outward_rounded,
                    size: 18,
                    color: ClinicColors.primary,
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

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: ClinicColors.surface,
            borderRadius: BorderRadius.circular(11),
            border: Border.all(color: ClinicColors.borderTeal),
          ),
          child: Icon(icon, color: ClinicColors.primary, size: 19),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: ClinicTypography.body(
                  12.5,
                  color: ClinicColors.primary,
                  weight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                body,
                style: ClinicTypography.body(
                  14,
                  color: ClinicColors.ink,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
