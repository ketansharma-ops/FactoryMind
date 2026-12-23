import 'dart:math' as math;

/// Result of deterministic statistical anomaly analysis on a machine's telemetry.
class AnomalyEvaluation {
  final double zScoreTemp;
  final double zScoreVibration;
  final double ewmaTemp;
  final double ewmaVibration;
  final double trendSlopeTemp;
  final double trendSlopeVib;
  final double riskScore; // 0..100
  final double healthScore; // 0..100
  final String severity; // healthy | warning | critical | failed | maintenance
  final bool isAnomaly;
  final List<String> contributors;

  const AnomalyEvaluation({
    required this.zScoreTemp,
    required this.zScoreVibration,
    required this.ewmaTemp,
    required this.ewmaVibration,
    required this.trendSlopeTemp,
    required this.trendSlopeVib,
    required this.riskScore,
    required this.healthScore,
    required this.severity,
    required this.isAnomaly,
    required this.contributors,
  });

  String get reasonSummary =>
      contributors.isEmpty ? 'Operating within nominal tolerances' : contributors.join('; ');
}

/// Deterministic multi-signal anomaly detector combining:
/// 1. Rolling mean & std Z-score
/// 2. Exponentially Weighted Moving Average (EWMA)
/// 3. Linear trend-slope degradation detection
/// 4. Physical threshold checks
class AnomalyDetector {
  static const double ewmaAlpha = 0.35;

  static AnomalyEvaluation evaluate({
    required double temperature,
    required double nominalTemp,
    required double maxTemp,
    required double vibration,
    required double nominalVibration,
    required double maxVibration,
    required double loadPercent,
    required double prevEwmaTemp,
    required double prevEwmaVibration,
    required double wearFactor,
    required List<double> recentTemps,
    required List<double> recentVibs,
    String? activeFaultType,
    String? currentStatus,
  }) {
    if (currentStatus == 'maintenance') {
      return AnomalyEvaluation(
        zScoreTemp: 0,
        zScoreVibration: 0,
        ewmaTemp: nominalTemp,
        ewmaVibration: nominalVibration,
        trendSlopeTemp: 0,
        trendSlopeVib: 0,
        riskScore: 12,
        healthScore: 76,
        severity: 'maintenance',
        isAnomaly: false,
        contributors: const ['Scheduled or corrective maintenance active'],
      );
    }

    // Rolling baseline statistics (with minimum std floor to prevent divide-by-zero).
    final tempStats = _meanStd(recentTemps, fallbackMean: nominalTemp, minStd: 2.2);
    final vibStats = _meanStd(recentVibs, fallbackMean: nominalVibration, minStd: 0.28);

    final zTemp = (temperature - tempStats.mean) / tempStats.std;
    final zVib = (vibration - vibStats.mean) / vibStats.std;

    // EWMA update
    final ewmaTemp = ewmaAlpha * temperature + (1 - ewmaAlpha) * prevEwmaTemp;
    final ewmaVib = ewmaAlpha * vibration + (1 - ewmaAlpha) * prevEwmaVibration;

    // Trend slope across recent readings (positive = climbing/degrading)
    final slopeTemp = _linearSlope([...recentTemps, temperature]);
    final slopeVib = _linearSlope([...recentVibs, vibration]);

    // Normalized threshold pressures (0..1+)
    final tempRange = math.max(1.0, maxTemp - nominalTemp);
    final vibRange = math.max(0.2, maxVibration - nominalVibration);
    final tempPressure = ((temperature - nominalTemp) / tempRange).clamp(0.0, 1.6);
    final vibPressure = ((vibration - nominalVibration) / vibRange).clamp(0.0, 1.6);
    final ewmaTempPressure = ((ewmaTemp - nominalTemp) / tempRange).clamp(0.0, 1.5);
    final ewmaVibPressure = ((ewmaVib - nominalVibration) / vibRange).clamp(0.0, 1.5);

    // Multi-signal risk score (0..100, synthetic engineering heuristic)
    var risk = 0.0;
    risk += tempPressure * 34.0;
    risk += vibPressure * 28.0;
    risk += (ewmaTempPressure * 0.5 + ewmaVibPressure * 0.5) * 14.0;
    risk += (math.max(0.0, zTemp - 1.5) * 4.5).clamp(0.0, 12.0);
    risk += (math.max(0.0, zVib - 1.5) * 4.0).clamp(0.0, 12.0);
    risk += (math.max(0.0, slopeTemp - 0.6) * 3.0).clamp(0.0, 8.0);
    risk += (math.max(0.0, slopeVib - 0.08) * 12.0).clamp(0.0, 8.0);
    risk += (wearFactor * 18.0).clamp(0.0, 12.0);
    if (loadPercent > 92) {
      risk += ((loadPercent - 92) * 0.8).clamp(0.0, 8.0);
    }

    final contributors = <String>[];
    if (temperature >= maxTemp) {
      contributors.add('Temperature ${temperature.toStringAsFixed(1)}°C exceeded limit ${maxTemp.toStringAsFixed(0)}°C');
    } else if (tempPressure > 0.55) {
      contributors.add('Elevated temperature ${temperature.toStringAsFixed(1)}°C (EWMA ${ewmaTemp.toStringAsFixed(1)}°C)');
    }
    if (zTemp > 2.2) {
      contributors.add('Temp Z-score ${zTemp.toStringAsFixed(2)}σ above rolling baseline');
    }
    if (vibration >= maxVibration) {
      contributors.add('Vibration ${vibration.toStringAsFixed(2)} mm/s exceeded limit ${maxVibration.toStringAsFixed(1)}');
    } else if (vibPressure > 0.55) {
      contributors.add('Elevated vibration ${vibration.toStringAsFixed(2)} mm/s (EWMA ${ewmaVib.toStringAsFixed(2)})');
    }
    if (zVib > 2.2) {
      contributors.add('Vibration Z-score ${zVib.toStringAsFixed(2)}σ above rolling baseline');
    }
    if (slopeTemp > 1.2) {
      contributors.add('Rapid thermal climb (+${slopeTemp.toStringAsFixed(1)}°C/tick)');
    }
    if (slopeVib > 0.16) {
      contributors.add('Rising vibration trend (+${slopeVib.toStringAsFixed(2)} mm/s/tick)');
    }

    if (activeFaultType == 'breakdown' || activeFaultType == 'backup_failure') {
      risk = math.max(risk, 96.0);
      contributors.insert(0, 'Hard equipment fault detected ($activeFaultType)');
    } else if (activeFaultType == 'conveyor_blockage') {
      risk = math.max(risk, 84.0);
      contributors.insert(0, 'Conveyor jam halting material flow');
    } else if (activeFaultType == 'quality_failure') {
      risk = math.max(risk, 74.0);
      contributors.insert(0, 'Process tolerance drift causing batch defects');
    } else if (activeFaultType == 'bottleneck') {
      risk = math.max(risk, 62.0);
      contributors.insert(0, 'Queue saturation & throughput bottleneck');
    }

    risk = risk.clamp(2.0, 99.5);
    final health = (100.0 - risk * 0.92 - wearFactor * 12.0).clamp(4.0, 99.5);

    String severity;
    if (activeFaultType == 'breakdown' ||
        activeFaultType == 'backup_failure' ||
        risk >= 90.0) {
      severity = 'failed';
    } else if (risk >= 65.0 || temperature >= maxTemp || vibration >= maxVibration) {
      severity = 'critical';
    } else if (risk >= 38.0 || zTemp >= 2.2 || zVib >= 2.2) {
      severity = 'warning';
    } else {
      severity = 'healthy';
    }

    final isAnomaly = severity != 'healthy' || zTemp >= 2.2 || zVib >= 2.2;

    return AnomalyEvaluation(
      zScoreTemp: _round2(zTemp),
      zScoreVibration: _round2(zVib),
      ewmaTemp: _round2(ewmaTemp),
      ewmaVibration: _round2(ewmaVib),
      trendSlopeTemp: _round2(slopeTemp),
      trendSlopeVib: _round2(slopeVib),
      riskScore: _round1(risk),
      healthScore: _round1(health),
      severity: severity,
      isAnomaly: isAnomaly,
      contributors: contributors,
    );
  }

  static ({double mean, double std}) _meanStd(
    List<double> values, {
    required double fallbackMean,
    required double minStd,
  }) {
    if (values.length < 3) {
      return (mean: fallbackMean, std: minStd);
    }
    final mean = values.reduce((a, b) => a + b) / values.length;
    var variance = 0.0;
    for (final v in values) {
      final d = v - mean;
      variance += d * d;
    }
    variance /= values.length;
    return (mean: mean, std: math.max(minStd, math.sqrt(variance)));
  }

  static double _linearSlope(List<double> values) {
    final n = values.length;
    if (n < 3) return 0.0;
    final start = math.max(0, n - 6);
    final slice = values.sublist(start);
    final m = slice.length;
    final meanX = (m - 1) / 2.0;
    final meanY = slice.reduce((a, b) => a + b) / m;
    var num = 0.0;
    var den = 0.0;
    for (var i = 0; i < m; i++) {
      final dx = i - meanX;
      num += dx * (slice[i] - meanY);
      den += dx * dx;
    }
    return den <= 1e-9 ? 0.0 : num / den;
  }

  static double _round1(double v) => (v * 10).roundToDouble() / 10.0;
  static double _round2(double v) => (v * 100).roundToDouble() / 100.0;
}
