import 'package:flutter/material.dart';
import '../data/clinic_data.dart';
import '../theme/clinic_theme.dart';
import '../utils/link_opener.dart';

class DoctorAndHighlightsSection extends StatelessWidget {
  const DoctorAndHighlightsSection({
    super.key,
    required this.doctorKey,
    required this.highlightsKey,
    required this.onBookTap,
  });

  final GlobalKey doctorKey;
  final GlobalKey highlightsKey;
  final VoidCallback onBookTap;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 960;
    final isTablet = width >= 640;

    return Column(
      children: [
        Container(
          key: doctorKey,
          width: double.infinity,
          color: ClinicColors.surfaceTint,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1220),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isTablet ? 28 : 16,
                  vertical: isTablet ? 80 : 56,
                ),
                child: isDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Expanded(flex: 9, child: _DoctorPortraitCard()),
                          const SizedBox(width: 56),
                          Expanded(
                            flex: 12,
                            child: _DoctorBio(
                              isTablet: true,
                              onBookTap: onBookTap,
                            ),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const _DoctorPortraitCard(),
                          const SizedBox(height: 36),
                          _DoctorBio(
                            isTablet: isTablet,
                            onBookTap: onBookTap,
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
        Container(
          key: highlightsKey,
          width: double.infinity,
          color: ClinicColors.primaryDark,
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
                    Text(
                      'WHY VIJAYAWADA FAMILIES TRUST US',
                      style: ClinicTypography.eyebrow(
                        color: ClinicColors.accent,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Thoughtful Dentistry Built Around Your Schedule & Comfort',
                      style: ClinicTypography.heading(
                        isTablet ? 38 : 30,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 36),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final columns = constraints.maxWidth >= 960
                            ? 4
                            : constraints.maxWidth >= 560
                                ? 2
                                : 1;
                        const gap = 20.0;
                        final cardWidth =
                            (constraints.maxWidth - gap * (columns - 1)) /
                                columns;

                        return Wrap(
                          spacing: gap,
                          runSpacing: gap,
                          children: clinicHighlights.map((item) {
                            return SizedBox(
                              width: cardWidth,
                              child: Container(
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.06),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color:
                                        Colors.white.withValues(alpha: 0.12),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 42,
                                          height: 42,
                                          decoration: BoxDecoration(
                                            color: ClinicColors.accent
                                                .withValues(alpha: 0.18),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Icon(
                                            item.icon,
                                            color: ClinicColors.accent,
                                            size: 22,
                                          ),
                                        ),
                                        const Spacer(),
                                        Text(
                                          item.metric,
                                          style: ClinicTypography.body(
                                            12,
                                            color: ClinicColors.accent,
                                            weight: FontWeight.w700,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 18),
                                    Text(
                                      item.title,
                                      style: ClinicTypography.heading(
                                        22,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      item.description,
                                      style: ClinicTypography.body(
                                        13.5,
                                        color: Colors.white
                                            .withValues(alpha: 0.78),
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
      ],
    );
  }
}

class _DoctorPortraitCard extends StatelessWidget {
  const _DoctorPortraitCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: ClinicColors.surface, width: 6),
        boxShadow: [
          BoxShadow(
            color: ClinicColors.primaryDark.withValues(alpha: 0.11),
            blurRadius: 32,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: AspectRatio(
          aspectRatio: 3 / 4,
          child: Image.asset(
            'assets/images/dr_salma_portrait.jpg',
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            errorBuilder: (_, _, _) => Container(
              color: ClinicColors.primarySoft,
              child: const Center(
                child: Icon(
                  Icons.person_outline_rounded,
                  size: 72,
                  color: ClinicColors.primary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DoctorBio extends StatelessWidget {
  const _DoctorBio({
    required this.isTablet,
    required this.onBookTap,
  });

  final bool isTablet;
  final VoidCallback onBookTap;

  @override
  Widget build(BuildContext context) {
    const credentials = [
      'BDS — Sibar Institute of Dental Sciences',
      'Over 17 years of hands-on clinical dental practice in Vijayawada',
      'Specialized focus on painless extractions, implants, braces & preventive dentistry',
      'Verified practitioner on Practo with approachable ₹50 clinic consultation',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('MEET YOUR DENTIST', style: ClinicTypography.eyebrow()),
        const SizedBox(height: 12),
        Text(
          ClinicInfo.doctorName,
          style: ClinicTypography.heading(isTablet ? 44 : 34),
        ),
        const SizedBox(height: 6),
        Text(
          '${ClinicInfo.doctorDegree}  •  ${ClinicInfo.experienceLabel}',
          style: ClinicTypography.body(
            15,
            color: ClinicColors.primary,
            weight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: ClinicColors.surface,
            borderRadius: BorderRadius.circular(18),
            border: const Border(
              left: BorderSide(color: ClinicColors.accent, width: 3.5),
            ),
          ),
          child: Text(
            '“Every patient deserves unhurried time, clear explanations, and gentle hands. Good dentistry is never rushed—it is built on trust and long-term oral health.”',
            style: ClinicTypography.heading(21, color: ClinicColors.ink)
                .copyWith(fontStyle: FontStyle.italic, height: 1.35),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Serving patients across Benz Circle, Autonagar, and Labbipet, Dr. Salma Mohammed combines solid clinical foundations with a calm, reassuring chairside manner—making dental visits comfortable for first-time patients, children, and seniors alike.',
          style: ClinicTypography.body(15),
        ),
        const SizedBox(height: 22),
        ...credentials.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 3),
                  child: Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: ClinicColors.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item,
                    style: ClinicTypography.body(
                      14.5,
                      color: ClinicColors.ink,
                      weight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 14,
          runSpacing: 12,
          children: [
            ElevatedButton(
              onPressed: onBookTap,
              child: const Text('Schedule with Dr. Salma'),
            ),
            OutlinedButton.icon(
              onPressed: () => openExternalUrl(ClinicInfo.practoUrl),
              icon: const Icon(Icons.verified_outlined, size: 17),
              label: const Text('Verify on Practo'),
            ),
          ],
        ),
      ],
    );
  }
}
