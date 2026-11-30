import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:iconsax/iconsax.dart';
import 'package:t_store/core/theme/app_colors.dart';
import 'package:t_store/core/theme/app_radius.dart';
import 'package:t_store/core/theme/app_spacing.dart';
import 'package:t_store/core/utils/helpers/localization_extension.dart';
import 'package:t_store/core/utils/helpers/whatsapp_helper.dart';

/// Ultra-luxurious, state-of-the-art Apple HIG modal sheets for
/// Privacy Policy, Terms & Conditions, and About App.
class LegalPolicySheets {
  const LegalPolicySheets._();

  static void showPrivacyPolicy(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: false, // Prevents duplicate framework drag handle
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => LuxurySheetContainer(
        title: l10n.privacyPolicy,
        subtitle: l10n.privacyPolicySubtitle,
        heroIcon: Iconsax.shield_tick5,
        heroGradient: [palette.primary, const Color(0xFFC39A45)],
        actionLabel: 'حسناً، فهمت ذلك',
        children: const [
          LuxuryClauseCard(
            icon: Iconsax.personalcard5,
            iconColor: Color(0xFF2563EB),
            iconBg: Color(0xFFEFF6FF),
            clauseNumber: '١',
            title: 'جمع واستخدام البيانات الضرورية',
            body:
                'نقتصر في جمع البيانات على ما يلزم لمعالجة وتوصيل مشترياتك (الاسم، رقم الجوال، وعنوان التوصيل المختار) لضمان تسليم فائق الدقة.',
          ),
          LuxuryClauseCard(
            icon: Iconsax.security_safe5,
            iconColor: Color(0xFF059669),
            iconBg: Color(0xFFECFDF5),
            clauseNumber: '٢',
            title: 'أمان وتشفير المعلومات السحابية',
            body:
                'تُحفظ كافة البيانات مشفرة بتقنيات حديثة عبر خوادم Supabase المعتمدة والمحمية ببروتوكولات أمان صارمة تمنع أي وصول غير مصرح به.',
          ),
          LuxuryClauseCard(
            icon: Iconsax.lock5,
            iconColor: Color(0xFF7C3AED),
            iconBg: Color(0xFFF5F3FF),
            clauseNumber: '٣',
            title: 'سرية تامة وعدم مشاركة البيانات',
            body:
                'نلتزم التزاماً مطلقاً بعدم بيع أو تأجير أي بيانات لطرف ثالث. تقتصر المشاركة على مندوب الشحن المباشر لتسليم طلبك إلى العنوان المحدد.',
          ),
          LuxuryClauseCard(
            icon: Iconsax.user_edit5,
            iconColor: Color(0xFFDC2626),
            iconBg: Color(0xFFFEF2F2),
            clauseNumber: '٤',
            title: 'حق التحكم الكامل وتعديل البيانات',
            body:
                'يحق لك تعديل بياناتك أو حذف حسابك وعناوينك في أي وقت مباشرة عبر إعدادات التطبيق أو عبر التواصل مع خدمة العملاء.',
          ),
        ],
      ),
    );
  }

  static void showTermsAndConditions(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: false, // Prevents duplicate framework drag handle
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => LuxurySheetContainer(
        title: l10n.termsAndConditions,
        subtitle: l10n.termsAndConditionsSubtitle,
        heroIcon: Iconsax.document_text5,
        heroGradient: [
          palette.primary,
          const Color(0xFFC39A45),
        ],
        actionLabel: 'حسناً، فهمت ذلك',
        children: const [
          LuxuryClauseCard(
            icon: Iconsax.verify5,
            iconColor: Color(0xFF059669),
            iconBg: Color(0xFFECFDF5),
            clauseNumber: '١',
            title: 'شروط الحساب والاستخدام العادل',
            body:
                'يلتزم العميل بتقديم بيانات صحيحة ومحدثة عند إتمام الطلبات. يُحظر استخدام المنصة بأي وسيلة تخالف القوانين أو تعطل تجربة الآخرين.',
          ),
          LuxuryClauseCard(
            icon: Iconsax.wallet_35,
            iconColor: Color(0xFFD97706),
            iconBg: Color(0xFFFFFBEB),
            clauseNumber: '٢',
            title: 'شفافية الأسعار وطرق الدفع',
            body:
                'كافة الأسعار معلنة بالريال اليمني/السعودي بوضوح وشفافية. نوفر خيارات الدفع عند الاستلام والحوالات المالية الرسمية المعتمدة.',
          ),
          LuxuryClauseCard(
            icon: Iconsax.truck_fast,
            iconColor: Color(0xFF2563EB),
            iconBg: Color(0xFFEFF6FF),
            clauseNumber: '٣',
            title: 'الشحن والتوصيل لكافة المحافظات',
            body:
                'نحرص على توصيل الطلبات في أسرع وقت بالتنسيق مع شبكات التوصيل المحلية في مختلف المحافظات مع تحديث فوري لحالة الشحنة.',
          ),
          LuxuryClauseCard(
            icon: Iconsax.refresh_circle5,
            iconColor: Color(0xFF0D9488),
            iconBg: Color(0xFFF0FDFA),
            clauseNumber: '٤',
            title: 'ضمان الاستبدال والاسترجاع',
            body:
                'يحق للعميل استبدال أو استرجاع المنتج بحالته وتغليفه الأصلي خلال ٣ أيام من تاريخ الاستلام، مع إمكانية المعاينة عند التسليم.',
          ),
        ],
      ),
    );
  }

  static void showAboutApp(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final isDark = palette.isDark;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: false, // Prevents duplicate framework drag handle
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => LuxurySheetContainer(
        title: l10n.aboutApp,
        subtitle: l10n.aboutAppSubtitle,
        heroIcon: Iconsax.shop5,
        heroGradient: [palette.primary, const Color(0xFFC39A45)],
        actionLabel: 'إغلاق النافذة',
        children: [
          // 1. Hero App Identity Card
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [palette.surfaceSecondary, palette.surface]
                    : [
                        palette.primarySoft.withValues(alpha: 0.90),
                        const Color(0xFFFFFDF9),
                      ],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: palette.primary.withValues(alpha: isDark ? 0.30 : 0.18),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: palette.primary.withValues(
                    alpha: isDark ? 0.25 : 0.08,
                  ),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                // Brand Emblem
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF654321), // Yemeni Coffee
                        Color(0xFF8B5A2B),
                        Color(0xFFC39A45), // Gold/Amber
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF654321).withValues(alpha: 0.40),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(Iconsax.shop, color: Colors.white, size: 38),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'متجر TStore',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: palette.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(
                      color: palette.primary.withValues(alpha: 0.25),
                      width: 0.8,
                    ),
                  ),
                  child: Text(
                    '${l10n.versionLabel} • معايير Apple HIG الرسمية',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: palette.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  l10n.aboutAppDescription,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.6,
                    color: palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // 2. Engineering & Development Platter
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: isDark
                  ? palette.surfaceSecondary.withValues(alpha: 0.70)
                  : const Color(0xFFF9F7F4),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: palette.border.withValues(alpha: 0.65)),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Icon(
                      Iconsax.code,
                      color: Color(0xFF38BDF8),
                      size: 22,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.developedBy,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: palette.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.developerTeamName,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: palette.textPrimary,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: palette.surface,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    border: Border.all(color: palette.border),
                  ),
                  child: Text(
                    'Flutter & Cloud',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: palette.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // 3. Luxurious WhatsApp Direct Support Button
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                HapticFeedback.lightImpact();
                TWhatsAppHelper.openChat(
                  message:
                      'السلام عليكم، أود التواصل مع فريق دعم متجر TStore للاستفسار.',
                );
              },
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: Ink(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF25D366), Color(0xFF1EBE5D)],
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF25D366).withValues(alpha: 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      CupertinoIcons.chat_bubble_2_fill,
                      color: Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    const Text(
                      'محادثة الدعم الفوري عبر واتساب',
                      style: TextStyle(
                        fontFamily: 'GretaArabic',
                        color: Colors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Icon(
                      context.isRtl
                          ? CupertinoIcons.arrow_left
                          : CupertinoIcons.arrow_right,
                      color: Colors.white,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // 4. Cultural Pride & Copyright Footer
          Center(
            child: Column(
              children: [
                Text(
                  'صُنع بكل فخر واعتزاز لخدمة المجتمع اليمني 🇾🇪',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: palette.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '© 2026 TStore by Silicon Apex. All rights reserved.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: palette.textTertiary,
                    fontSize: 10.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Floating iOS 18 Platter Sheet Container with single drag handle,
/// ambient drop shadow, and floating circular close button.
class LuxurySheetContainer extends StatelessWidget {
  const LuxurySheetContainer({
    super.key,
    required this.title,
    required this.subtitle,
    required this.heroIcon,
    required this.heroGradient,
    required this.children,
    required this.actionLabel,
  });

  final String title;
  final String subtitle;
  final IconData heroIcon;
  final List<Color> heroGradient;
  final List<Widget> children;
  final String actionLabel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = palette.isDark;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.88,
      ),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        border: Border(
          top: BorderSide(
            color: isDark
                ? Colors.white.withValues(alpha: 0.15)
                : palette.border.withValues(alpha: 0.80),
            width: 1.0,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.60 : 0.18),
            blurRadius: 36,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Single, perfectly proportioned Apple pill handle (no duplicate!)
            Center(
              child: Container(
                width: 38,
                height: 4.5,
                margin: const EdgeInsets.only(top: 10, bottom: 8),
                decoration: BoxDecoration(
                  color: palette.borderStrong.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            ),

            // Top Bar with Hero Icon, Title, and Floating Circular Close Button
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.xs,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  // Hero Gradient Squircle Icon
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: heroGradient,
                      ),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: heroGradient.first.withValues(alpha: 0.35),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(heroIcon, color: Colors.white, size: 24),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                              ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: palette.textSecondary),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  // Subtle circular Apple close button
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        Navigator.of(context).pop();
                      },
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.10)
                              : Colors.black.withValues(alpha: 0.05),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(
                            CupertinoIcons.xmark,
                            size: 15,
                            color: palette.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // Scrollable Content
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
            ),
            const Divider(height: 1),

            // Bottom Dismiss Action (Luxurious Capsule Button)
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                bottomInset > 0 ? bottomInset : AppSpacing.md,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: palette.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                  ),
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    actionLabel,
                    style: const TextStyle(
                      fontFamily: 'GretaArabic',
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Luxurious Clause Card with colored squircle badge, bold title, and refined typography.
class LuxuryClauseCard extends StatelessWidget {
  const LuxuryClauseCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.clauseNumber,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String clauseNumber;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = palette.isDark;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: isDark
            ? palette.surfaceSecondary.withValues(alpha: 0.70)
            : const Color(0xFFF9F7F4),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : palette.border.withValues(alpha: 0.65),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: isDark ? iconColor.withValues(alpha: 0.18) : iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(child: Icon(icon, color: iconColor, size: 19)),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: palette.border.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  clauseNumber,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: palette.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 44),
            child: Text(
              body,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                height: 1.55,
                color: palette.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
