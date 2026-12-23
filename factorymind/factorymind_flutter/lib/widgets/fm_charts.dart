import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/fm_theme.dart';

/// Lightweight interactive line chart painted via CustomPainter (zero heavy chart deps).
/// Supports optional nominal & critical threshold dashed lines + hover/tap crosshair tooltip.
class FmLineChart extends StatefulWidget {
  final String title;
  final String unit;
  final List<double> values;
  final List<String> xLabels;
  final Color lineColor;
  final double? nominalLine;
  final double? maxLine;
  final double height;

  const FmLineChart({
    super.key,
    required this.title,
    required this.unit,
    required this.values,
    required this.xLabels,
    this.lineColor = FmColors.ink,
    this.nominalLine,
    this.maxLine,
    this.height = 175,
  });

  @override
  State<FmLineChart> createState() => _FmLineChartState();
}

class _FmLineChartState extends State<FmLineChart> {
  int? _hoverIdx;

  @override
  Widget build(BuildContext context) {
    final latest = widget.values.isNotEmpty ? widget.values.last : 0.0;
    final activeIdx = (_hoverIdx != null && _hoverIdx! < widget.values.length)
        ? _hoverIdx!
        : (widget.values.isNotEmpty ? widget.values.length - 1 : null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.title.toUpperCase(),
                style: FmTypography.mono(10.5, color: FmColors.muted, weight: FontWeight.w600),
              ),
            ),
            if (activeIdx != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                color: FmColors.ink,
                child: Text(
                  '${widget.xLabels.length > activeIdx ? widget.xLabels[activeIdx] : ""}  ${widget.values[activeIdx].toStringAsFixed(widget.unit == "mm/s" ? 2 : 1)} ${widget.unit}',
                  style: FmTypography.mono(10.5, color: FmColors.accent, weight: FontWeight.w600),
                ),
              )
            else
              Text(
                '${latest.toStringAsFixed(1)} ${widget.unit}',
                style: FmTypography.mono(11, color: FmColors.ink, weight: FontWeight.w600),
              ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: widget.height,
          width: double.infinity,
          child: RepaintBoundary(
            child: MouseRegion(
              onExit: (_) => setState(() => _hoverIdx = null),
              onHover: (evt) {
                if (widget.values.length < 2) return;
                final box = context.findRenderObject() as RenderBox?;
                if (box == null) return;
                final plotW = math.max(1.0, box.size.width - 42);
                final rel = ((evt.localPosition.dx - 38) / plotW).clamp(0.0, 1.0);
                final idx = (rel * (widget.values.length - 1)).round();
                if (idx != _hoverIdx) setState(() => _hoverIdx = idx);
              },
              child: CustomPaint(
                painter: _LineChartPainter(
                  values: widget.values,
                  lineColor: widget.lineColor,
                  nominalLine: widget.nominalLine,
                  maxLine: widget.maxLine,
                  hoverIndex: _hoverIdx,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<double> values;
  final Color lineColor;
  final double? nominalLine;
  final double? maxLine;
  final int? hoverIndex;

  _LineChartPainter({
    required this.values,
    required this.lineColor,
    this.nominalLine,
    this.maxLine,
    this.hoverIndex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 38.0;
    const rightPad = 8.0;
    const topPad = 10.0;
    const botPad = 18.0;
    final chartW = size.width - leftPad - rightPad;
    final chartH = size.height - topPad - botPad;
    if (chartW <= 10 || chartH <= 10) return;

    if (values.isEmpty) {
      final tp = TextPainter(
        text: TextSpan(text: 'NO TELEMETRY DATA', style: FmTypography.mono(11, color: FmColors.muted)),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(leftPad + (chartW - tp.width) / 2, topPad + chartH / 2 - 6));
      return;
    }

    var minV = values.reduce(math.min);
    var maxV = values.reduce(math.max);
    if (nominalLine != null) {
      minV = math.min(minV, nominalLine!);
      maxV = math.max(maxV, nominalLine!);
    }
    if (maxLine != null) {
      maxV = math.max(maxV, maxLine!);
    }
    final pad = math.max(1.0, (maxV - minV) * 0.14);
    minV = math.max(0.0, minV - pad);
    maxV = maxV + pad;
    final span = math.max(0.5, maxV - minV);

    double yFor(double v) => topPad + chartH - ((v - minV) / span) * chartH;
    double xFor(int i) => values.length == 1
        ? leftPad + chartW / 2
        : leftPad + (i / (values.length - 1)) * chartW;

    // Grid lines & Y labels
    final gridPaint = Paint()..color = FmColors.border.withValues(alpha: 0.7)..strokeWidth = 1;
    for (var g = 0; g <= 3; g++) {
      final val = minV + (span * g / 3.0);
      final y = yFor(val);
      canvas.drawLine(Offset(leftPad, y), Offset(leftPad + chartW, y), gridPaint);
      final tp = TextPainter(
        text: TextSpan(
          text: val >= 10 ? val.toStringAsFixed(0) : val.toStringAsFixed(1),
          style: FmTypography.mono(9.5, color: FmColors.muted),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(leftPad - tp.width - 5, y - tp.height / 2));
    }

    // Nominal dashed line
    if (nominalLine != null) {
      _drawDashed(canvas, leftPad, leftPad + chartW, yFor(nominalLine!), FmColors.healthy.withValues(alpha: 0.65));
    }
    // Critical threshold dashed line
    if (maxLine != null) {
      _drawDashed(canvas, leftPad, leftPad + chartW, yFor(maxLine!), FmColors.critical.withValues(alpha: 0.75));
    }

    // Area fill under curve
    final path = Path();
    final area = Path();
    for (var i = 0; i < values.length; i++) {
      final x = xFor(i);
      final y = yFor(values[i]);
      if (i == 0) {
        path.moveTo(x, y);
        area.moveTo(x, topPad + chartH);
        area.lineTo(x, y);
      } else {
        path.lineTo(x, y);
        area.lineTo(x, y);
      }
    }
    area.lineTo(xFor(values.length - 1), topPad + chartH);
    area.close();

    canvas.drawPath(
      area,
      Paint()..color = lineColor.withValues(alpha: 0.08),
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = lineColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeJoin = StrokeJoin.round,
    );

    // Highlight latest point
    final lastPt = Offset(xFor(values.length - 1), yFor(values.last));
    canvas.drawCircle(lastPt, 4, Paint()..color = lineColor);
    canvas.drawCircle(lastPt, 2, Paint()..color = FmColors.accent);

    // Hover crosshair
    if (hoverIndex != null && hoverIndex! >= 0 && hoverIndex! < values.length) {
      final hx = xFor(hoverIndex!);
      final hy = yFor(values[hoverIndex!]);
      canvas.drawLine(
        Offset(hx, topPad),
        Offset(hx, topPad + chartH),
        Paint()..color = FmColors.ink.withValues(alpha: 0.35)..strokeWidth = 1,
      );
      canvas.drawCircle(Offset(hx, hy), 5, Paint()..color = FmColors.ink);
      canvas.drawCircle(Offset(hx, hy), 2.5, Paint()..color = FmColors.accent);
    }
  }

  void _drawDashed(Canvas canvas, double x1, double x2, double y, Color color) {
    final p = Paint()..color = color..strokeWidth = 1;
    var x = x1;
    while (x < x2) {
      canvas.drawLine(Offset(x, y), Offset(math.min(x + 5, x2), y), p);
      x += 9;
    }
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) => true;
}

/// Clean horizontal bar item for benchmark comparisons and recovery breakdowns.
class FmComparisonBar extends StatelessWidget {
  final String label;
  final double value;
  final double maxValue;
  final String formattedValue;
  final Color color;
  final String? badge;

  const FmComparisonBar({
    super.key,
    required this.label,
    required this.value,
    required this.maxValue,
    required this.formattedValue,
    this.color = FmColors.ink,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final ratio = maxValue <= 0 ? 0.0 : (value / maxValue).clamp(0.02, 1.0);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: FmTypography.body(12.5, weight: FontWeight.w600),
                      ),
                    ),
                    if (badge != null) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                        color: FmColors.accent,
                        child: Text(badge!, style: FmTypography.mono(9.5, weight: FontWeight.w700)),
                      ),
                    ],
                  ],
                ),
              ),
              Text(formattedValue, style: FmTypography.mono(12, weight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 4),
          Container(
            height: 10,
            width: double.infinity,
            decoration: BoxDecoration(
              color: FmColors.surface2,
              borderRadius: BorderRadius.circular(1),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: ratio,
              child: Container(color: color),
            ),
          ),
        ],
      ),
    );
  }
}

/// Stacked normalized criterion breakdown bar for RecoveryPlan scoring.
class FmStackedScoreBar extends StatelessWidget {
  final double downtime;
  final double cost;
  final double delay;
  final double throughput;
  final double quality;

  const FmStackedScoreBar({
    super.key,
    required this.downtime,
    required this.cost,
    required this.delay,
    required this.throughput,
    required this.quality,
  });

  @override
  Widget build(BuildContext context) {
    final total = downtime + cost + delay + throughput + quality;
    final parts = [
      ('DOWN', downtime, FmColors.ink),
      ('COST', cost, const Color(0xFF4F4F4D)),
      ('DELAY', delay, FmColors.warning),
      ('THRU', throughput, FmColors.maintenance),
      ('QUAL', quality, FmColors.critical),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 12,
          decoration: BoxDecoration(
            border: Border.all(color: FmColors.border),
            color: FmColors.bg,
          ),
          child: Row(
            children: total <= 1e-6
                ? [Expanded(child: Container(color: FmColors.healthy.withValues(alpha: 0.35)))]
                : parts
                    .where((p) => p.$2 > 0.001)
                    .map(
                      (p) => Expanded(
                        flex: math.max(1, (p.$2 * 1000).round()),
                        child: Tooltip(
                          message: '${p.$1}: ${p.$2.toStringAsFixed(3)}',
                          child: Container(color: p.$3),
                        ),
                      ),
                    )
                    .toList(),
          ),
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 10,
          runSpacing: 2,
          children: parts
              .map(
                (p) => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 7, height: 7, color: p.$3),
                    const SizedBox(width: 4),
                    Text('${p.$1} ${p.$2.toStringAsFixed(2)}', style: FmTypography.mono(9.5, color: FmColors.muted)),
                  ],
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
