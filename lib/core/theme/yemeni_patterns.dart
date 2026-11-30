import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/constants/yemen_locations.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';

/// Authentic Yemeni architectural ornament painter representing the Sana'ani
/// "Qamariya" (القمريات الصنعانية) and traditional geometric stone friezes.
///
/// Designed to provide subtle, premium cultural watermark identity without
/// visual clutter or generic motifs.
class YemeniQamariyaPainter extends CustomPainter {
  const YemeniQamariyaPainter({
    this.color = AppColors.accent,
    this.opacity = 0.12,
    this.strokeWidth = 1.2,
  });

  final Color color;
  final double opacity;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..color = color.withValues(alpha: opacity * 0.4)
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height);
    final maxRadius = math.min(size.width / 2, size.height);
    if (maxRadius <= 10) return;

    // Draw outer Qamariya arch (concentric semicircular / pointed bands)
    for (int r = 1; r <= 3; r++) {
      final currentRadius = maxRadius * (r / 3.0);
      final rect = Rect.fromCircle(center: center, radius: currentRadius);
      canvas.drawArc(rect, math.pi, math.pi, false, paint);
    }

    // Radiating geometric rays and facet triangles (Sana'ani stained glass motif)
    const raysCount = 12;
    for (int i = 0; i <= raysCount; i++) {
      final angle = math.pi + (i * math.pi / raysCount);
      final p1 = Offset(
        center.dx + (maxRadius * 0.33) * math.cos(angle),
        center.dy + (maxRadius * 0.33) * math.sin(angle),
      );
      final p2 = Offset(
        center.dx + maxRadius * math.cos(angle),
        center.dy + maxRadius * math.sin(angle),
      );
      canvas.drawLine(p1, p2, paint);

      // Draw subtle diamond facets between rays at alternating levels
      if (i < raysCount) {
        final midAngle = angle + (math.pi / (raysCount * 2));
        final facetCenter = Offset(
          center.dx + (maxRadius * 0.66) * math.cos(midAngle),
          center.dy + (maxRadius * 0.66) * math.sin(midAngle),
        );
        final diamondPath = Path();
        const dSize = 4.0;
        diamondPath.moveTo(facetCenter.dx, facetCenter.dy - dSize);
        diamondPath.lineTo(facetCenter.dx + dSize, facetCenter.dy);
        diamondPath.lineTo(facetCenter.dx, facetCenter.dy + dSize);
        diamondPath.lineTo(facetCenter.dx - dSize, facetCenter.dy);
        diamondPath.close();
        canvas.drawPath(diamondPath, fillPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant YemeniQamariyaPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.opacity != opacity ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

/// A subtle horizontal divider incorporating a centered Yemeni geometric emblem.
class YemeniDivider extends StatelessWidget {
  const YemeniDivider({
    super.key,
    this.indent = 0,
    this.endIndent = 0,
    this.color,
  });

  final double indent;
  final double endIndent;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final stroke = color ?? palette.border;
    final accent = palette.accent;

    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: indent,
        end: endIndent,
        top: AppSpacing.sm,
        bottom: AppSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(child: Divider(color: stroke, thickness: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Transform.rotate(
                  angle: math.pi / 4,
                  child: Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      color: accent,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Transform.rotate(
                  angle: math.pi / 4,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: palette.primary,
                      borderRadius: BorderRadius.circular(1.5),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Transform.rotate(
                  angle: math.pi / 4,
                  child: Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      color: accent,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(child: Divider(color: stroke, thickness: 1)),
        ],
      ),
    );
  }
}

/// Minimalist vector logo combining the iconic Yemeni Sana'ani arch with coffee branch essence.
class YemeniBrandLogo extends StatelessWidget {
  const YemeniBrandLogo({
    super.key,
    this.size = 36,
    this.showText = true,
    this.isLight = false,
  });

  final double size;
  final bool showText;
  final bool isLight;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final mainColor = isLight ? AppColors.white : palette.primary;
    final accentColor = isLight ? AppColors.accent : palette.accent;
    final textColor = isLight ? AppColors.white : palette.textPrimary;
    final subtextColor = isLight
        ? AppColors.white.withValues(alpha: 0.8)
        : palette.textSecondary;

    final logoIcon = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isLight
            ? AppColors.white.withValues(alpha: 0.18)
            : palette.primarySoft,
        borderRadius: BorderRadius.circular(size * 0.3),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.4),
          width: 1.5,
        ),
      ),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Iconsax.shop,
              size: size * 0.52,
              color: mainColor,
            ),
            Positioned(
              top: 3,
              child: Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accentColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (!showText) return logoIcon;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        logoIcon,
        const SizedBox(width: AppSpacing.sm),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.appName,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
            ),
            Text(
              l10n.appTagline,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: subtextColor,
                    fontSize: 8.5,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Interactive Yemeni Delivery Location Pill displayed in the Header.
/// Allows the user to quickly view and switch their target Yemeni Governorate & District.
class YemeniLocationPill extends StatefulWidget {
  const YemeniLocationPill({
    super.key,
    this.isLight = true,
  });

  final bool isLight;

  @override
  State<YemeniLocationPill> createState() => _YemeniLocationPillState();
}

class _YemeniLocationPillState extends State<YemeniLocationPill> {
  String _selectedGov = 'صنعاء';
  String _selectedDistrict = 'أمانة العاصمة / السبعين';

  void _openLocationPicker(BuildContext context) {
    final l10n = context.l10n;
    final palette = context.palette;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: palette.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (sheetContext) {
        String tempGov = _selectedGov;
        String tempDist = _selectedDistrict;

        return StatefulBuilder(
          builder: (context, setSheetState) {
            final districts = YemenLocations.getDistricts(tempGov);
            if (!districts.contains(tempDist)) {
              tempDist = districts.first;
            }

            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  left: AppSpacing.lg,
                  right: AppSpacing.lg,
                  top: AppSpacing.lg,
                  bottom: MediaQuery.viewInsetsOf(context).bottom + AppSpacing.lg,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Iconsax.location5, color: palette.primary, size: 22),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            'اختر موقع التوصيل',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.of(sheetContext).pop(),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'نقدم خدمات التوصيل السريع لكافة المحافظات والمديريات اليمنية',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: palette.textSecondary,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'المحافظة',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    DropdownButtonFormField<String>(
                      initialValue: tempGov,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Iconsax.map_1),
                      ),
                      items: YemenLocations.governorates.map((gov) {
                        return DropdownMenuItem(
                          value: gov,
                          child: Text(gov),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val == null) return;
                        setSheetState(() {
                          tempGov = val;
                          final newDistricts = YemenLocations.getDistricts(val);
                          tempDist = newDistricts.first;
                        });
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'المديرية / المنطقة',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    DropdownButtonFormField<String>(
                      initialValue: tempDist,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Iconsax.buildings),
                      ),
                      items: districts.map((dist) {
                        return DropdownMenuItem(
                          value: dist,
                          child: Text(dist),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val == null) return;
                        setSheetState(() => tempDist = val);
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: palette.primary,
                          foregroundColor: AppColors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppRadius.button),
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            _selectedGov = tempGov;
                            _selectedDistrict = tempDist;
                          });
                          Navigator.of(sheetContext).pop();
                        },
                        child: Text(
                          l10n.done,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final bg = widget.isLight
        ? AppColors.white.withValues(alpha: 0.16)
        : palette.surfaceMuted;
    final fg = widget.isLight ? AppColors.white : palette.textPrimary;
    final iconColor = widget.isLight ? AppColors.accent : palette.accent;

    return Semantics(
      button: true,
      label: 'موقع التوصيل: $_selectedGov، $_selectedDistrict',
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        onTap: () => _openLocationPicker(context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: iconColor.withValues(alpha: 0.35),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Iconsax.location5, size: 13, color: iconColor),
              const SizedBox(width: 4),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 150),
                child: Text(
                  '$_selectedGov • $_selectedDistrict',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: fg,
                        fontWeight: FontWeight.w600,
                        fontSize: 10.5,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 2),
              Icon(Icons.keyboard_arrow_down, size: 14, color: fg),
            ],
          ),
        ),
      ),
    );
  }
}
