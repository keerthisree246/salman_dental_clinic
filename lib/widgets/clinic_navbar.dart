import 'package:flutter/material.dart';
import '../data/clinic_data.dart';
import '../theme/clinic_theme.dart';
import '../utils/link_opener.dart';

class ClinicNavbar extends StatelessWidget {
  const ClinicNavbar({
    super.key,
    required this.onNavigate,
    required this.onBookTap,
    required this.onMenuTap,
    required this.isElevated,
  });

  final void Function(String section) onNavigate;
  final VoidCallback onBookTap;
  final VoidCallback onMenuTap;
  final bool isElevated;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 1120;
    final showPhone = width >= 1280;
    final isTablet = width >= 640;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      decoration: BoxDecoration(
        color: ClinicColors.canvas.withValues(alpha: isElevated ? 0.96 : 0.9),
        border: Border(
          bottom: BorderSide(
            color: isElevated
                ? ClinicColors.border
                : ClinicColors.border.withValues(alpha: 0.4),
          ),
        ),
        boxShadow: isElevated
            ? [
                BoxShadow(
                  color: ClinicColors.ink.withValues(alpha: 0.05),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 28 : 16,
              vertical: 14,
            ),
            child: Row(
              children: [
                InkWell(
                  onTap: () => onNavigate('top'),
                  borderRadius: BorderRadius.circular(12),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: ClinicColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.spa_outlined,
                          color: Colors.white,
                          size: 21,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            ClinicInfo.clinicName,
                            style: ClinicTypography.heading(
                              isTablet ? 21 : 18,
                              color: ClinicColors.ink,
                            ),
                          ),
                          Text(
                            ClinicInfo.locationShort.toUpperCase(),
                            style: ClinicTypography.body(
                              10,
                              color: ClinicColors.primary,
                              weight: FontWeight.w700,
                              height: 1.2,
                            ).copyWith(letterSpacing: 1.3),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (isDesktop) ...[
                  const SizedBox(width: 24),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _NavLink(
                              label: 'Treatments',
                              onTap: () => onNavigate('treatments'),
                            ),
                            _NavLink(
                              label: 'Dr. Salma',
                              onTap: () => onNavigate('doctor'),
                            ),
                            _NavLink(
                              label: 'Why Us',
                              onTap: () => onNavigate('highlights'),
                            ),
                            _NavLink(
                              label: 'Reviews',
                              onTap: () => onNavigate('reviews'),
                            ),
                            _NavLink(
                              label: 'Visit & Hours',
                              onTap: () => onNavigate('booking'),
                            ),
                            if (showPhone) ...[
                              const SizedBox(width: 10),
                              TextButton.icon(
                                onPressed: () =>
                                    openExternalUrl(ClinicInfo.phoneHref),
                                icon: const Icon(
                                  Icons.phone_outlined,
                                  size: 16,
                                  color: ClinicColors.primary,
                                ),
                                label: Text(
                                  ClinicInfo.phoneDisplay,
                                  style: ClinicTypography.body(
                                    13,
                                    color: ClinicColors.ink,
                                    weight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: onBookTap,
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 14,
                                ),
                              ),
                              child: const Text('Book Appointment'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  const Spacer(),
                  if (isTablet)
                    ElevatedButton(
                      onPressed: onBookTap,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 12,
                        ),
                      ),
                      child: const Text('Book Visit'),
                    ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: onMenuTap,
                    icon: const Icon(Icons.menu_rounded),
                    color: ClinicColors.ink,
                    tooltip: 'Open navigation menu',
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(
            widget.label,
            style: ClinicTypography.body(
              14,
              color: _hovered ? ClinicColors.primary : ClinicColors.inkMuted,
              weight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
