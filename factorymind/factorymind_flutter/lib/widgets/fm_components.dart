import 'package:flutter/material.dart';
import '../theme/fm_theme.dart';

/// Crisp rectangular Swiss-editorial panel with hairline border and minimal radius.
class FmPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final Color borderColor;
  final double radius;

  const FmPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color = FmColors.surface,
    this.borderColor = FmColors.border,
    this.radius = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: borderColor, width: 1),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: child,
    );
  }
}

/// Editorial numbered section header (`01 // SECTION TITLE` + thin hairline rule).
class FmSectionHeader extends StatelessWidget {
  final String index;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const FmSectionHeader({
    super.key,
    required this.index,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              color: FmColors.ink,
              child: Text(
                index,
                style: FmTypography.mono(11, color: FmColors.accent, weight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.toUpperCase(),
                    style: FmTypography.display(22, weight: FontWeight.w800, letterSpacing: 0.2),
                  ),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        subtitle!,
                        style: FmTypography.body(12.5, color: FmColors.muted),
                      ),
                    ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
        const SizedBox(height: 8),
        const Divider(color: FmColors.border, height: 1, thickness: 1),
      ],
    );
  }
}

/// Compact industrial status badge (minimal visual noise, uppercase mono).
class FmStatusTag extends StatelessWidget {
  final String label;
  final String statusKey;
  final bool inverted;

  const FmStatusTag({
    super.key,
    required this.label,
    required this.statusKey,
    this.inverted = false,
  });

  @override
  Widget build(BuildContext context) {
    final fg = FmColors.statusColor(statusKey);
    final bg = inverted ? fg.withValues(alpha: 0.2) : FmColors.statusBg(statusKey);
    final text = _humanize(label);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: fg.withValues(alpha: 0.45), width: 1),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: fg, shape: BoxShape.rectangle),
          ),
          const SizedBox(width: 5),
          Text(
            text,
            style: FmTypography.mono(10.5, color: inverted ? Colors.white : fg, weight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  static String _humanize(String s) {
    return s
        .replaceAllMapped(RegExp(r'([a-z])([A-Z])'), (m) => '${m[1]} ${m[2]}')
        .replaceAll('_', ' ')
        .replaceAll('-', ' ')
        .toUpperCase();
  }
}

/// High-contrast KPI block supporting normal, dark charcoal, and yellow accent variants.
class FmKpiBlock extends StatelessWidget {
  final String label;
  final String value;
  final String? subtext;
  final bool isDark;
  final bool isAccent;
  final Color? valueColor;
  final IconData? icon;

  const FmKpiBlock({
    super.key,
    required this.label,
    required this.value,
    this.subtext,
    this.isDark = false,
    this.isAccent = false,
    this.valueColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isAccent
        ? FmColors.accent
        : (isDark ? FmColors.dark : FmColors.surface);
    final border = isAccent
        ? FmColors.ink
        : (isDark ? FmColors.darkBorder : FmColors.border);
    final labelColor = isAccent
        ? FmColors.ink.withValues(alpha: 0.8)
        : (isDark ? FmColors.darkMuted : FmColors.muted);
    final mainValColor = valueColor ??
        (isAccent
            ? FmColors.ink
            : (isDark ? FmColors.accent : FmColors.ink));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        border: Border.all(color: border, width: 1),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FmTypography.mono(10.5, color: labelColor, weight: FontWeight.w600),
                ),
              ),
              if (icon != null)
                Icon(icon, size: 14, color: labelColor),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: FmTypography.display(32, color: mainValColor, weight: FontWeight.w800, height: 1.0),
          ),
          if (subtext != null) ...[
            const SizedBox(height: 4),
            Text(
              subtext!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FmTypography.body(11.5, color: labelColor),
            ),
          ],
        ],
      ),
    );
  }
}

enum FmButtonStyle { primary, accent, outline, danger }

/// Crisp rectangular industrial action button.
class FmButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final FmButtonStyle style;
  final IconData? icon;
  final bool isLoading;
  final bool compact;

  const FmButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = FmButtonStyle.primary,
    this.icon,
    this.isLoading = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final disabled = onPressed == null || isLoading;
    Color bg;
    Color fg;
    Color border;
    switch (style) {
      case FmButtonStyle.primary:
        bg = disabled ? FmColors.surface2 : FmColors.ink;
        fg = disabled ? FmColors.muted : FmColors.accent;
        border = bg;
        break;
      case FmButtonStyle.accent:
        bg = disabled ? FmColors.surface2 : FmColors.accent;
        fg = FmColors.ink;
        border = FmColors.ink;
        break;
      case FmButtonStyle.outline:
        bg = FmColors.surface;
        fg = disabled ? FmColors.muted : FmColors.ink;
        border = FmColors.ink;
        break;
      case FmButtonStyle.danger:
        bg = disabled ? FmColors.surface2 : FmColors.critical;
        fg = Colors.white;
        border = bg;
        break;
    }

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(2),
      child: InkWell(
        onTap: disabled ? null : onPressed,
        borderRadius: BorderRadius.circular(2),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 10 : 14,
            vertical: compact ? 7 : 10,
          ),
          decoration: BoxDecoration(
            border: Border.all(color: border, width: 1),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isLoading)
                SizedBox(
                  width: 13,
                  height: 13,
                  child: CircularProgressIndicator(strokeWidth: 2, color: fg),
                )
              else if (icon != null)
                Icon(icon, size: compact ? 14 : 16, color: fg),
              if (icon != null || isLoading) const SizedBox(width: 7),
              Text(
                label.toUpperCase(),
                style: FmTypography.mono(
                  compact ? 11 : 11.5,
                  color: fg,
                  weight: FontWeight.w600,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Informational / synthetic disclaimer banner.
class FmNoticeBar extends StatelessWidget {
  final String text;
  final Color color;
  final Color bgColor;
  final IconData icon;

  const FmNoticeBar({
    super.key,
    required this.text,
    this.color = FmColors.ink,
    this.bgColor = FmColors.surface2,
    this.icon = Icons.info_outline,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: color.withValues(alpha: 0.35)),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: FmTypography.body(12.5, color: color, weight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

/// Clean empty state widget.
class FmEmptyState extends StatelessWidget {
  final String title;
  final String description;
  final Widget? action;

  const FmEmptyState({
    super.key,
    required this.title,
    required this.description,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return FmPanel(
      color: FmColors.bg,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title.toUpperCase(), style: FmTypography.display(20, color: FmColors.ink)),
            const SizedBox(height: 6),
            Text(
              description,
              textAlign: TextAlign.center,
              style: FmTypography.body(13, color: FmColors.muted),
            ),
            if (action != null) ...[
              const SizedBox(height: 14),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
