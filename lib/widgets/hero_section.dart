import 'package:flutter/material.dart';
import '../data/clinic_data.dart';
import '../theme/clinic_theme.dart';
import '../utils/link_opener.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onBookTap,
    required this.onExploreTreatments,
  });

  final VoidCallback onBookTap;
  final VoidCallback onExploreTreatments;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 960;
    final isTablet = width >= 640;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [ClinicColors.canvas, ClinicColors.surfaceTint],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              isTablet ? 28 : 16,
              isDesktop ? 56 : 32,
              isTablet ? 28 : 16,
              isDesktop ? 72 : 48,
            ),
            child: Column(
              children: [
                if (isDesktop)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 11,
                        child: _HeroCopy(
                          isDesktop: true,
                          isTablet: true,
                          onBookTap: onBookTap,
                          onExploreTreatments: onExploreTreatments,
                        ),
                      ),
                      const SizedBox(width: 56),
                      const Expanded(flex: 10, child: _HeroVisualCard()),
                    ],
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroCopy(
                        isDesktop: false,
                        isTablet: isTablet,
                        onBookTap: onBookTap,
                        onExploreTreatments: onExploreTreatments,
                      ),
                      const SizedBox(height: 36),
                      const _HeroVisualCard(),
                    ],
                  ),
                SizedBox(height: isDesktop ? 56 : 40),
                const _TrustStrip(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.isDesktop,
    required this.isTablet,
    required this.onBookTap,
    required this.onExploreTreatments,
  });

  final bool isDesktop;
  final bool isTablet;
  final VoidCallback onBookTap;
  final VoidCallback onExploreTreatments;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: ClinicColors.surface,
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: ClinicColors.borderTeal),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF1F9D6B),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  'Benz Circle, Vijayawada  •  Open 9:00 AM – 9:00 PM',
                  style: ClinicTypography.body(
                    12.5,
                    color: ClinicColors.primaryDark,
                    weight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Gentle, Precision Dental Care in the Heart of Vijayawada.',
          style: ClinicTypography.display(
            isDesktop
                ? 58
                : isTablet
                    ? 46
                    : 38,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Led by ${ClinicInfo.doctorName} (${ClinicInfo.doctorDegree}) with over 17 years of clinical experience. From painless wisdom tooth extractions and implants to braces and family checkups—thoughtful care tailored to your comfort.',
          style: ClinicTypography.body(
            isTablet ? 16.5 : 15,
            color: ClinicColors.inkMuted,
          ),
        ),
        const SizedBox(height: 30),
        Wrap(
          spacing: 14,
          runSpacing: 12,
          children: [
            ElevatedButton.icon(
              onPressed: onBookTap,
              icon: const Icon(Icons.calendar_today_outlined, size: 17),
              label: const Text('Book an Appointment'),
            ),
            OutlinedButton.icon(
              onPressed: () => openExternalUrl(ClinicInfo.practoUrl),
              icon: const Icon(Icons.open_in_new_rounded, size: 17),
              label: const Text('View Practo Profile'),
            ),
          ],
        ),
        const SizedBox(height: 20),
        InkWell(
          onTap: onExploreTreatments,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Explore dental treatments & care',
                  style: ClinicTypography.body(
                    14,
                    color: ClinicColors.primary,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.arrow_downward_rounded,
                  size: 16,
                  color: ClinicColors.primary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HeroVisualCard extends StatelessWidget {
  const _HeroVisualCard();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: ClinicColors.surface, width: 6),
            boxShadow: [
              BoxShadow(
                color: ClinicColors.primaryDark.withValues(alpha: 0.12),
                blurRadius: 36,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: Image.asset(
                'assets/images/hero_clinic.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: ClinicColors.primarySoft,
                  child: const Center(
                    child: Icon(
                      Icons.local_hospital_outlined,
                      size: 64,
                      color: ClinicColors.primary,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 18,
          bottom: 18,
          right: 18,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: ClinicColors.surface.withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: ClinicColors.border),
              boxShadow: [
                BoxShadow(
                  color: ClinicColors.ink.withValues(alpha: 0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: ClinicColors.accentSoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.verified_user_outlined,
                    color: ClinicColors.accent,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${ClinicInfo.doctorName}, BDS',
                        style: ClinicTypography.body(
                          14,
                          color: ClinicColors.ink,
                          weight: FontWeight.w700,
                          height: 1.25,
                        ),
                      ),
                      Text(
                        'Consultation ${ClinicInfo.consultationFee}  •  Near Prithi House, Benz Circle',
                        style: ClinicTypography.body(
                          12.5,
                          color: ClinicColors.inkMuted,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TrustStrip extends StatelessWidget {
  const _TrustStrip();

  @override
  Widget build(BuildContext context) {
    const items = [
      ('17+ Years', 'Clinical dental experience'),
      ('₹50', 'Accessible consultation fee'),
      ('9 AM – 9 PM', 'Convenient daily clinic hours'),
      ('Benz Circle', 'Central Vijayawada location'),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
      decoration: BoxDecoration(
        color: ClinicColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: ClinicColors.border),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 700;
          if (isWide) {
            return Row(
              children: [
                for (int i = 0; i < items.length; i++) ...[
                  Expanded(
                    child: _TrustMetric(
                      value: items[i].$1,
                      label: items[i].$2,
                    ),
                  ),
                  if (i < items.length - 1)
                    Container(
                      width: 1,
                      height: 40,
                      color: ClinicColors.border,
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                ],
              ],
            );
          }

          return Wrap(
            spacing: 24,
            runSpacing: 18,
            children: items
                .map(
                  (item) => SizedBox(
                    width: (constraints.maxWidth - 24) / 2,
                    child: _TrustMetric(value: item.$1, label: item.$2),
                  ),
                )
                .toList(),
          );
        },
      ),
    );
  }
}

class _TrustMetric extends StatelessWidget {
  const _TrustMetric({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: ClinicTypography.heading(26, color: ClinicColors.primary),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: ClinicTypography.body(
            13,
            color: ClinicColors.inkMuted,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}
