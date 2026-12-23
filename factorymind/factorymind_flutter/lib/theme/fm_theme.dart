import 'package:flutter/material.dart';

/// FactoryMind retro-editorial industrial design tokens.
/// Core palette extracted directly from the EchoVerse 2026 PDF.
class FmColors {
  FmColors._();

  // Exact PDF / Prompt Core Palette
  static const Color bg = Color(0xFFF6F5F2); // Warm paper background
  static const Color ink = Color(0xFF171717); // Near-black charcoal primary text
  static const Color accent = Color(0xFFFFF700); // Signature safety yellow
  static const Color accentDim = Color(0xFFE5DE00);
  static const Color surface2 = Color(0xFFDDDDDA); // Concrete gray secondary surface
  static const Color surface = Color(0xFFFFFFFF); // Crisp white panel surface
  static const Color muted = Color(0xFF51514F); // Technical annotation text
  static const Color border = Color(0xFFCACAC6); // Hairline Swiss grid border

  // Dark Charcoal Priority Panels
  static const Color dark = Color(0xFF171717);
  static const Color darkElevated = Color(0xFF232321);
  static const Color darkBorder = Color(0xFF3A3A37);
  static const Color darkMuted = Color(0xFFB5B5B0);

  // Sparing Operational Health Accents
  static const Color healthy = Color(0xFF1A7A42);
  static const Color healthyBg = Color(0xFFE3F2E8);
  static const Color warning = Color(0xFFC27400);
  static const Color warningBg = Color(0xFFFFF0D6);
  static const Color critical = Color(0xFFC62828);
  static const Color criticalBg = Color(0xFFFCE4E4);
  static const Color maintenance = Color(0xFF34567A);
  static const Color maintenanceBg = Color(0xFFE4ECF4);

  static Color statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'healthy':
      case 'completed':
      case 'resolved':
      case 'passed':
      case 'released':
      case 'approved':
      case 'inprogress':
      case 'running':
        return healthy;
      case 'warning':
      case 'atrisk':
      case 'pending':
      case 'awaitingapproval':
      case 'inspectionrequired':
      case 'rework':
      case 'rerouted':
      case 'replanning':
      case 'investigating':
      case 'planning':
        return warning;
      case 'critical':
      case 'failed':
      case 'delayed':
      case 'quarantined':
      case 'rejected':
      case 'blocked':
      case 'invalidated':
        return critical;
      case 'maintenance':
      case 'paused':
      case 'queued':
      case 'open':
      case 'idle':
      case 'revised':
        return maintenance;
      default:
        return muted;
    }
  }

  static Color statusBg(String status) {
    switch (status.toLowerCase()) {
      case 'healthy':
      case 'completed':
      case 'resolved':
      case 'passed':
      case 'released':
      case 'approved':
        return healthyBg;
      case 'warning':
      case 'atrisk':
      case 'pending':
      case 'awaitingapproval':
      case 'inspectionrequired':
      case 'rework':
      case 'replanning':
      case 'rerouted':
        return warningBg;
      case 'critical':
      case 'failed':
      case 'delayed':
      case 'quarantined':
      case 'rejected':
      case 'blocked':
      case 'invalidated':
        return criticalBg;
      case 'maintenance':
      case 'paused':
        return maintenanceBg;
      default:
        return surface2;
    }
  }
}

class FmTypography {
  FmTypography._();

  static const String displayFamily = 'BarlowCondensed';
  static const String bodyFamily = 'Barlow';
  static const String monoFamily = 'IBMPlexMono';

  static TextStyle display(double size, {Color color = FmColors.ink, FontWeight weight = FontWeight.w800, double height = 0.96, double letterSpacing = -0.5}) {
    return TextStyle(
      fontFamily: displayFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle body(double size, {Color color = FmColors.ink, FontWeight weight = FontWeight.w400, double height = 1.4}) {
    return TextStyle(
      fontFamily: bodyFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
    );
  }

  static TextStyle mono(double size, {Color color = FmColors.ink, FontWeight weight = FontWeight.w500, double letterSpacing = 0.2}) {
    return TextStyle(
      fontFamily: monoFamily,
      fontSize: size,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing,
    );
  }
}

ThemeData buildFactoryMindTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: FmColors.bg,
    fontFamily: FmTypography.bodyFamily,
    colorScheme: const ColorScheme.light(
      primary: FmColors.ink,
      onPrimary: FmColors.accent,
      secondary: FmColors.accent,
      onSecondary: FmColors.ink,
      surface: FmColors.surface,
      onSurface: FmColors.ink,
      outline: FmColors.border,
      error: FmColors.critical,
    ),
    dividerTheme: const DividerThemeData(
      color: FmColors.border,
      thickness: 1,
      space: 1,
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: FmColors.ink,
      inactiveTrackColor: FmColors.surface2,
      thumbColor: FmColors.accent,
      overlayColor: FmColors.accent.withValues(alpha: 0.25),
      trackHeight: 4,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: FmColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(3),
        borderSide: const BorderSide(color: FmColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(3),
        borderSide: const BorderSide(color: FmColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(3),
        borderSide: const BorderSide(color: FmColors.ink, width: 1.5),
      ),
      labelStyle: FmTypography.body(13, color: FmColors.muted),
    ),
  );
  return base;
}
