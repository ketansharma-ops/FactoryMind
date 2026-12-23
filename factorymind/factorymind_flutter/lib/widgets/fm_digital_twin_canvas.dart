import 'dart:math' as math;
import 'package:factorymind_client/factorymind_client.dart';
import 'package:flutter/material.dart';
import '../theme/fm_theme.dart';

/// Interactive industrial schematic digital twin representing the actual 8-machine
/// production line, directed dependencies, backup routing, live telemetry,
/// cascading impact highlights, and Original vs Proposed recovery state.
class FmDigitalTwinCanvas extends StatelessWidget {
  final List<Machine> machines;
  final List<MachineDependency> dependencies;
  final String selectedMachineCode;
  final ImpactGraphResultDto? impactGraph;
  final bool showProposed;
  final RecoveryPlan? recommendedPlan;
  final ValueChanged<String> onSelectMachine;

  const FmDigitalTwinCanvas({
    super.key,
    required this.machines,
    required this.dependencies,
    required this.selectedMachineCode,
    required this.impactGraph,
    required this.showProposed,
    required this.recommendedPlan,
    required this.onSelectMachine,
  });

  static const double canvasW = 1380;
  static const double canvasH = 420;
  static const double nodeW = 158;
  static const double nodeH = 104;

  @override
  Widget build(BuildContext context) {
    final directSet = impactGraph?.directlyAffected.toSet() ?? const <String>{};
    final indirectSet = impactGraph?.indirectlyAffected.toSet() ?? const <String>{};
    final backupTarget = showProposed ? recommendedPlan?.backupMachineCode : null;
    final recoveredCode = showProposed ? recommendedPlan?.targetMachineCode : null;

    return Container(
      decoration: BoxDecoration(
        color: FmColors.surface,
        border: Border.all(color: FmColors.border),
        borderRadius: BorderRadius.circular(3),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final autoScale = (constraints.maxWidth / canvasW).clamp(0.55, 1.0);
          return InteractiveViewer(
            minScale: 0.45,
            maxScale: 2.0,
            constrained: false,
            boundaryMargin: const EdgeInsets.all(60),
            child: Transform.scale(
              alignment: Alignment.topLeft,
              scale: autoScale,
              child: SizedBox(
                width: canvasW,
                height: canvasH,
                child: Stack(
                  children: [
              // Technical schematic grid & directed dependency edges
              Positioned.fill(
                child: RepaintBoundary(
                  child: CustomPaint(
                    painter: _SchematicEdgePainter(
                      machines: machines,
                      dependencies: dependencies,
                      selectedCode: selectedMachineCode,
                      directSet: directSet,
                      indirectSet: indirectSet,
                      backupHighlightCode: backupTarget,
                    ),
                  ),
                ),
              ),
              // Technical bay zone labels
              const _BayLabel(x: 40, y: 20, label: 'ZONE A // MILLING'),
              const _BayLabel(x: 280, y: 20, label: 'ZONE B // DRILLING & WELDING'),
              const _BayLabel(x: 720, y: 20, label: 'ZONE C // TRANSFER & ASSEMBLY'),
              const _BayLabel(x: 960, y: 20, label: 'ZONE D // QUALITY & PACK'),
              // Machine nodes
              for (final m in machines)
                Positioned(
                  left: m.posX,
                  top: m.posY,
                  width: nodeW,
                  height: nodeH,
                  child: _MachineNodeCard(
                    machine: m,
                    isSelected: m.machineCode == selectedMachineCode,
                    isDirectImpact: !showProposed && directSet.contains(m.machineCode),
                    isIndirectImpact: !showProposed && indirectSet.contains(m.machineCode),
                    isProposedRecovered: showProposed &&
                        m.machineCode == recoveredCode &&
                        recommendedPlan != null &&
                        (recommendedPlan!.strategyType == 'repair' ||
                            recommendedPlan!.strategyType == 'combined' ||
                            recommendedPlan!.strategyType == 'reallocate'),
                    isProposedBackupActive: showProposed && m.machineCode == backupTarget,
                    onTap: () => onSelectMachine(m.machineCode),
                  ),
                ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _BayLabel extends StatelessWidget {
  final double x;
  final double y;
  final String label;
  const _BayLabel({required this.x, required this.y, required this.label});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: x,
      top: y,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: FmColors.bg,
          border: Border.all(color: FmColors.border),
        ),
        child: Text(
          label,
          style: FmTypography.mono(9.5, color: FmColors.muted, weight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _MachineNodeCard extends StatelessWidget {
  final Machine machine;
  final bool isSelected;
  final bool isDirectImpact;
  final bool isIndirectImpact;
  final bool isProposedRecovered;
  final bool isProposedBackupActive;
  final VoidCallback onTap;

  const _MachineNodeCard({
    required this.machine,
    required this.isSelected,
    required this.isDirectImpact,
    required this.isIndirectImpact,
    required this.isProposedRecovered,
    required this.isProposedBackupActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveStatus = isProposedRecovered ? 'healthy' : machine.status;
    final stColor = FmColors.statusColor(effectiveStatus);
    final borderColor = isSelected
        ? FmColors.ink
        : (isProposedBackupActive
            ? FmColors.healthy
            : (isDirectImpact ? FmColors.critical : FmColors.border));
    final borderW = isSelected || isProposedBackupActive || isDirectImpact ? 2.0 : 1.0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected
              ? FmColors.dark
              : (isProposedBackupActive ? const Color(0xFFF3FBE8) : FmColors.surface),
          border: Border.all(color: borderColor, width: borderW),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top industrial status bar
            Container(
              height: 22,
              padding: const EdgeInsets.symmetric(horizontal: 7),
              color: isSelected ? FmColors.accent : stColor,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      machine.machineCode,
                      style: FmTypography.mono(
                        11,
                        color: isSelected ? FmColors.ink : Colors.white,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    isProposedRecovered
                        ? 'RECOVERED'
                        : (isProposedBackupActive
                            ? 'BACKUP ON'
                            : (isDirectImpact
                                ? 'IMPACT'
                                : (isIndirectImpact ? 'CASCADING' : 'Q:${machine.queueLength}'))),
                    style: FmTypography.mono(
                      8.5,
                      color: isSelected ? FmColors.ink : Colors.white,
                      weight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      machine.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FmTypography.body(
                        11.5,
                        color: isSelected ? Colors.white : FmColors.ink,
                        weight: FontWeight.w700,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${(isProposedRecovered ? machine.nominalTemp : machine.temperature).toStringAsFixed(1)}°C',
                          style: FmTypography.mono(
                            10.5,
                            color: isSelected ? FmColors.accent : FmColors.ink,
                            weight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${(isProposedRecovered ? machine.nominalVibration : machine.vibration).toStringAsFixed(2)} mm/s',
                          style: FmTypography.mono(
                            10,
                            color: isSelected ? FmColors.darkMuted : FmColors.muted,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 5,
                            color: isSelected ? FmColors.darkBorder : FmColors.surface2,
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: ((isProposedRecovered ? 94 : machine.healthScore) / 100.0).clamp(0.05, 1.0),
                              child: Container(color: stColor),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'H${(isProposedRecovered ? 94 : machine.healthScore).round()}',
                          style: FmTypography.mono(
                            9.5,
                            color: isSelected ? FmColors.darkMuted : FmColors.muted,
                            weight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      machine.activeFaultType != null && !isProposedRecovered
                          ? 'FAULT: ${machine.activeFaultType!.replaceAll("_", " ").toUpperCase()}'
                          : 'LOAD ${machine.loadPercent.round()}% · ${machine.energyKw.toStringAsFixed(1)}kW',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FmTypography.mono(
                        9,
                        color: machine.activeFaultType != null && !isProposedRecovered
                            ? (isSelected ? FmColors.accent : FmColors.critical)
                            : (isSelected ? FmColors.darkMuted : FmColors.muted),
                        weight: FontWeight.w600,
                      ),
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

class _SchematicEdgePainter extends CustomPainter {
  final List<Machine> machines;
  final List<MachineDependency> dependencies;
  final String selectedCode;
  final Set<String> directSet;
  final Set<String> indirectSet;
  final String? backupHighlightCode;

  _SchematicEdgePainter({
    required this.machines,
    required this.dependencies,
    required this.selectedCode,
    required this.directSet,
    required this.indirectSet,
    required this.backupHighlightCode,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Subtle blueprint engineering dot grid
    final gridPaint = Paint()..color = FmColors.border.withValues(alpha: 0.45)..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint..color = FmColors.border.withValues(alpha: 0.16));
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint..color = FmColors.border.withValues(alpha: 0.16));
    }

    final map = {for (final m in machines) m.machineCode: m};

    for (final dep in dependencies) {
      final a = map[dep.fromMachineCode];
      final b = map[dep.toMachineCode];
      if (a == null || b == null) continue;

      final start = Offset(a.posX + FmDigitalTwinCanvas.nodeW, a.posY + FmDigitalTwinCanvas.nodeH / 2);
      final end = Offset(b.posX, b.posY + FmDigitalTwinCanvas.nodeH / 2);

      // Handle vertical stacking (ASM-01 -> QLT-01) cleanly.
      final isVertical = (a.posX - b.posX).abs() < 20;
      final p1 = isVertical
          ? Offset(a.posX + FmDigitalTwinCanvas.nodeW / 2, a.posY + FmDigitalTwinCanvas.nodeH)
          : start;
      final p2 = isVertical
          ? Offset(b.posX + FmDigitalTwinCanvas.nodeW / 2, b.posY)
          : end;

      final isBackup = dep.dependencyType == 'backup';
      final isBackupActive = isBackup && backupHighlightCode == dep.fromMachineCode;
      final isImpactedEdge = !isBackup &&
          ((dep.fromMachineCode == selectedCode && directSet.contains(dep.toMachineCode)) ||
              (directSet.contains(dep.fromMachineCode) && indirectSet.contains(dep.toMachineCode)));

      final color = isBackupActive
          ? FmColors.healthy
          : (isImpactedEdge
              ? FmColors.critical
              : (isBackup ? FmColors.muted : FmColors.ink));
      final strokeW = (isBackupActive || isImpactedEdge) ? 2.6 : (isBackup ? 1.5 : 2.0);

      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeW;

      final path = Path();
      if (isVertical) {
        path.moveTo(p1.dx, p1.dy);
        path.lineTo(p2.dx, p2.dy);
      } else {
        final midX = (p1.dx + p2.dx) / 2;
        path.moveTo(p1.dx, p1.dy);
        path.cubicTo(midX, p1.dy, midX, p2.dy, p2.dx, p2.dy);
      }

      if (isBackup && !isBackupActive) {
        _drawDashedPath(canvas, path, paint);
      } else {
        canvas.drawPath(path, paint);
      }

      // Draw directional arrowhead at p2
      final tangent = isVertical ? const Offset(0, 1) : const Offset(1, 0);
      _drawArrow(canvas, p2, tangent, color, size: isImpactedEdge || isBackupActive ? 9 : 7);

      // Edge label for backup speed or conveyor (offset vertically per destination to prevent overlap)
      if (isBackup || dep.dependencyType == 'conveyor') {
        final offsetY = isBackup && dep.toMachineCode == 'WLD-01' ? 18.0 : -14.0;
        final offsetX = isBackup && dep.toMachineCode == 'WLD-01' ? 28.0 : -22.0;
        final mid = Offset((p1.dx + p2.dx) / 2 + offsetX, (p1.dy + p2.dy) / 2 + offsetY);
        final lbl = isBackup ? 'BACKUP ${(dep.speedFactor * 100).round()}%' : 'CONVEYOR';
        final tp = TextPainter(
          text: TextSpan(
            text: lbl,
            style: FmTypography.mono(8.5, color: color, weight: FontWeight.w700),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        canvas.drawRect(
          Rect.fromLTWH(mid.dx - 3, mid.dy - 1, tp.width + 6, tp.height + 2),
          Paint()..color = FmColors.bg,
        );
        tp.paint(canvas, mid);
      }
    }
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    for (final metric in path.computeMetrics()) {
      double dist = 0;
      while (dist < metric.length) {
        final next = math.min(dist + 7, metric.length);
        canvas.drawPath(metric.extractPath(dist, next), paint);
        dist += 12;
      }
    }
  }

  void _drawArrow(Canvas canvas, Offset tip, Offset dir, Color color, {double size = 7}) {
    final perp = Offset(-dir.dy, dir.dx);
    final p1 = tip - dir * size + perp * (size * 0.55);
    final p2 = tip - dir * size - perp * (size * 0.55);
    final path = Path()
      ..moveTo(tip.dx, tip.dy)
      ..lineTo(p1.dx, p1.dy)
      ..lineTo(p2.dx, p2.dy)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _SchematicEdgePainter oldDelegate) => true;
}
