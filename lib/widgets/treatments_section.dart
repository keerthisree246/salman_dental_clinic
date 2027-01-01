import 'package:flutter/material.dart';
import '../data/clinic_data.dart';
import '../theme/clinic_theme.dart';

class TreatmentsSection extends StatefulWidget {
  const TreatmentsSection({
    super.key,
    required this.onSelectTreatment,
  });

  final void Function(String treatmentTitle) onSelectTreatment;

  @override
  State<TreatmentsSection> createState() => _TreatmentsSectionState();
}

class _TreatmentsSectionState extends State<TreatmentsSection> {
  TreatmentCategory _selectedCategory = TreatmentCategory.all;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isTablet = width >= 640;

    final filtered = _selectedCategory == TreatmentCategory.all
        ? clinicTreatments
        : clinicTreatments
            .where((t) => t.category == _selectedCategory)
            .toList();

    return Container(
      width: double.infinity,
      color: ClinicColors.canvas,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 28 : 16,
              vertical: isTablet ? 80 : 56,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('CLINICAL SERVICES', style: ClinicTypography.eyebrow()),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.end,
                  runSpacing: 16,
                  spacing: 24,
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 620),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Comprehensive Dental Treatments Under One Roof',
                            style: ClinicTypography.heading(
                              isTablet ? 40 : 32,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'From routine preventive checkups to surgical extractions, implants, and orthodontic braces—every procedure follows strict sterilization and patient comfort standards.',
                            style: ClinicTypography.body(15.5),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: TreatmentCategory.values.map((category) {
                    final active = _selectedCategory == category;
                    return ChoiceChip(
                      label: Text(category.label),
                      selected: active,
                      showCheckmark: false,
                      onSelected: (_) {
                        setState(() => _selectedCategory = category);
                      },
                      labelStyle: ClinicTypography.body(
                        13.5,
                        color: active ? Colors.white : ClinicColors.inkMuted,
                        weight: FontWeight.w600,
                        height: 1.2,
                      ),
                      backgroundColor: ClinicColors.surface,
                      selectedColor: ClinicColors.primary,
                      side: BorderSide(
                        color:
                            active ? ClinicColors.primary : ClinicColors.border,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 32),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final columns = constraints.maxWidth >= 960
                        ? 3
                        : constraints.maxWidth >= 600
                            ? 2
                            : 1;
                    const gap = 22.0;
                    final cardWidth =
                        (constraints.maxWidth - gap * (columns - 1)) / columns;

                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: filtered.map((treatment) {
                        return SizedBox(
                          width: cardWidth,
                          child: _TreatmentCard(
                            treatment: treatment,
                            onBook: () =>
                                widget.onSelectTreatment(treatment.title),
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
    );
  }
}

class _TreatmentCard extends StatefulWidget {
  const _TreatmentCard({
    required this.treatment,
    required this.onBook,
  });

  final DentalTreatment treatment;
  final VoidCallback onBook;

  @override
  State<_TreatmentCard> createState() => _TreatmentCardState();
}

class _TreatmentCardState extends State<_TreatmentCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          color: ClinicColors.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: _hovered ? ClinicColors.primary : ClinicColors.border,
          ),
          boxShadow: [
            BoxShadow(
              color: ClinicColors.primaryDark
                  .withValues(alpha: _hovered ? 0.09 : 0.03),
              blurRadius: _hovered ? 24 : 12,
              offset: Offset(0, _hovered ? 10 : 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: _hovered
                        ? ClinicColors.primary
                        : ClinicColors.primarySoft,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    widget.treatment.icon,
                    color: _hovered ? Colors.white : ClinicColors.primary,
                    size: 24,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: ClinicColors.surfaceWarm,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    widget.treatment.careNote,
                    style: ClinicTypography.body(
                      11.5,
                      color: ClinicColors.inkMuted,
                      weight: FontWeight.w600,
                      height: 1.1,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              widget.treatment.title,
              style: ClinicTypography.heading(23),
            ),
            const SizedBox(height: 4),
            Text(
              widget.treatment.subtitle,
              style: ClinicTypography.body(
                13,
                color: ClinicColors.primary,
                weight: FontWeight.w600,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.treatment.description,
              style: ClinicTypography.body(14, height: 1.6),
            ),
            const SizedBox(height: 20),
            InkWell(
              onTap: widget.onBook,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Book consultation',
                      style: ClinicTypography.body(
                        13.5,
                        color: ClinicColors.primary,
                        weight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      size: 16,
                      color: ClinicColors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
