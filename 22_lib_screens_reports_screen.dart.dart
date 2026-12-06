import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// 9. تقارير المصروفات
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});
  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _DonutPainter extends CustomPainter {
  final List<double> values;
  final List<Color> colors;
  _DonutPainter(this.values, this.colors);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.14
      ..strokeCap = StrokeCap.butt;
    double start = -math.pi / 2;
    for (int i = 0; i < values.length; i++) {
      final sweep = 2 * math.pi * values[i];
      paint.color = colors[i];
      canvas.drawArc(rect.deflate(size.width * 0.07), start, sweep - 0.04,
          false, paint);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _ReportsScreenState extends State<ReportsScreen> {
  bool _monthly = true;

  Widget _seg(String label, bool active, VoidCallback onTap) => Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
                color: active ? AppColors.navy : Colors.transparent,
                borderRadius: BorderRadius.circular(20)),
            alignment: Alignment.center,
            child: Text(label,
                style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: active ? Colors.white : AppColors.text)),
          ),
        ),
      );

  Widget _legend(Color c, String label, String pct) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: c, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(width: 8),
          Text(pct, style: const TextStyle(color: AppColors.muted)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    const colors = [AppColors.yellow, AppColors.blue, AppColors.green];
    const shares = [0.42, 0.28, 0.30];
    return Scaffold(
      appBar: AppBar(title: const Text('التقارير')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border)),
          child: Row(children: [
            _seg('شهري', _monthly, () => setState(() => _monthly = true)),
            _seg('سنوي', !_monthly, () => setState(() => _monthly = false)),
          ]),
        ),
        const SizedBox(height: 16),
        AppCard(
          child: Row(children: [
            SizedBox(
              width: 150,
              height: 150,
              child: Stack(alignment: Alignment.center, children: [
                CustomPaint(
                    size: const Size(150, 150),
                    painter: _DonutPainter(shares, colors)),
                Text(money(SampleData.totalExpenses),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontWeight: FontWeight.w900, fontSize: 16)),
              ]),
            ),
            const SizedBox(width: 20),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _legend(AppColors.yellow, 'كهرباء', '42%'),
              _legend(AppColors.blue, 'مياه', '28%'),
              _legend(AppColors.green, 'إنترنت', '30%'),
            ]),
          ]),
        ),
        const SizedBox(height: 16),
        AppCard(
          child: SizedBox(
            height: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (int i = 0; i < SampleData.monthlyBars.length; i++)
                  Expanded(
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            height: 130 * SampleData.monthlyBars[i],
                            decoration: BoxDecoration(
                              color: i % 2 == 0
                                  ? AppColors.blue
                                  : AppColors.green,
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(6)),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(SampleData.months[i],
                              style: const TextStyle(
                                  fontSize: 9, color: AppColors.muted)),
                        ]),
                  ),
              ],
            ),
          ),
        ),
      ]),
    );
  }
}
