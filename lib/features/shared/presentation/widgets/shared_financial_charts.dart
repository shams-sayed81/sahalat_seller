import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sahalat/features/shared/domain/entities/shared_financial.dart';

// ─── Double Line Revenue Chart ──────────────────────────────────────────────

class DoubleLineRevenueChart extends StatelessWidget {
  final List<SharedDailyRevenue> revenues;

  const DoubleLineRevenueChart({super.key, required this.revenues});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE2E8F0)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'تحليل الإيرادات',
            style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 220,
            child: CustomPaint(
              painter: _DoubleLinePainter(revenues),
              size: Size.infinite,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _legendItem(const Color(0xFF3B82F6), 'الإيرادات الإجمالية'),
              const SizedBox(width: 24),
              _legendItem(const Color(0xFF10B981), 'صافي الإيرادات'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      children: [
        Container(width: 24, height: 3, color: color),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.black54)),
      ],
    );
  }
}

class _DoubleLinePainter extends CustomPainter {
  final List<SharedDailyRevenue> revenues;
  _DoubleLinePainter(this.revenues);

  @override
  void paint(Canvas canvas, Size size) {
    if (revenues.isEmpty) return;

    final maxVal = revenues.map((r) => r.grossAmount).reduce(max) * 1.2;
    final gridPaint = Paint()
      ..color = Colors.grey[200]!
      ..strokeWidth = 1;
    final grossPaint = Paint()
      ..color = const Color(0xFF3B82F6)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final netPaint = Paint()
      ..color = const Color(0xFF10B981)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final dotPaint = Paint()..style = PaintingStyle.fill;

    final chartHeight = size.height - 30;
    final segW = size.width / (revenues.length - 1);

    // Grid
    for (int i = 0; i <= 4; i++) {
      final y = chartHeight - (i / 4) * chartHeight;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
      final label = '${((maxVal * i / 4) / 1000).toStringAsFixed(0)}k';
      final tp = TextPainter(
        text: TextSpan(text: label, style: const TextStyle(fontSize: 9, color: Colors.grey)),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(2, y - 12));
    }

    // Lines
    final grossPts = <Offset>[];
    final netPts = <Offset>[];
    for (int i = 0; i < revenues.length; i++) {
      final x = i * segW;
      grossPts.add(Offset(x, chartHeight - (revenues[i].grossAmount / maxVal) * chartHeight));
      netPts.add(Offset(x, chartHeight - (revenues[i].netAmount / maxVal) * chartHeight));
    }

    final grossPath = Path()..moveTo(grossPts[0].dx, grossPts[0].dy);
    for (int i = 1; i < grossPts.length; i++) {
      final cp = Offset((grossPts[i - 1].dx + grossPts[i].dx) / 2, (grossPts[i - 1].dy + grossPts[i].dy) / 2);
      grossPath.quadraticBezierTo(grossPts[i - 1].dx, grossPts[i - 1].dy, cp.dx, cp.dy);
    }
    grossPath.lineTo(grossPts.last.dx, grossPts.last.dy);

    final netPath = Path()..moveTo(netPts[0].dx, netPts[0].dy);
    for (int i = 1; i < netPts.length; i++) {
      final cp = Offset((netPts[i - 1].dx + netPts[i].dx) / 2, (netPts[i - 1].dy + netPts[i].dy) / 2);
      netPath.quadraticBezierTo(netPts[i - 1].dx, netPts[i - 1].dy, cp.dx, cp.dy);
    }
    netPath.lineTo(netPts.last.dx, netPts.last.dy);

    canvas.drawPath(grossPath, grossPaint);
    canvas.drawPath(netPath, netPaint);

    // Dots + date labels
    for (int i = 0; i < revenues.length; i++) {
      dotPaint.color = const Color(0xFF3B82F6);
      canvas.drawCircle(grossPts[i], 4, dotPaint);
      canvas.drawCircle(grossPts[i], 2.5, Paint()..color = Colors.white);

      dotPaint.color = const Color(0xFF10B981);
      canvas.drawCircle(netPts[i], 4, dotPaint);
      canvas.drawCircle(netPts[i], 2.5, Paint()..color = Colors.white);

      final date = revenues[i].date.substring(5); // MM-DD
      final tp = TextPainter(
        text: TextSpan(text: date, style: const TextStyle(fontSize: 9, color: Colors.grey)),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(grossPts[i].dx - tp.width / 2, chartHeight + 6));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
}

// ─── Orders Bar Chart ────────────────────────────────────────────────────────

class OrdersBarChart extends StatelessWidget {
  final List<SharedDailyRevenue> revenues;

  const OrdersBarChart({super.key, required this.revenues});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE2E8F0)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'تحليل الطلبات',
            style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 260,
            child: CustomPaint(
              painter: _BarChartPainter(revenues),
              size: Size.infinite,
            ),
          ),
        ],
      ),
    );
  }
}

class _BarChartPainter extends CustomPainter {
  final List<SharedDailyRevenue> revenues;
  _BarChartPainter(this.revenues);

  @override
  void paint(Canvas canvas, Size size) {
    if (revenues.isEmpty) return;

    final maxOrders = revenues.map((r) => r.ordersCount).reduce(max).toDouble();
    final chartH = size.height - 50;
    final barW = (size.width / revenues.length) * 0.5;
    final gap = size.width / revenues.length;

    final gridPaint = Paint()..color = Colors.grey[200]!..strokeWidth = 1;
    for (int i = 0; i <= 4; i++) {
      final y = chartH - (i / 4) * chartH;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
      final label = '${(maxOrders * i / 4).toInt()}';
      final tp = TextPainter(
        text: TextSpan(text: label, style: const TextStyle(fontSize: 9, color: Colors.grey)),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(2, y - 10));
    }

    for (int i = 0; i < revenues.length; i++) {
      final isLast = i == revenues.length - 1;
      final x = i * gap + gap / 2 - barW / 2;
      final barH = (revenues[i].ordersCount / maxOrders) * chartH;
      final y = chartH - barH;

      if (isLast) {
        final bgRect = RRect.fromRectAndCorners(
          Rect.fromLTWH(x, 0, barW, chartH),
          topLeft: const Radius.circular(4),
          topRight: const Radius.circular(4),
        );
        canvas.drawRRect(bgRect, Paint()..color = Colors.grey[200]!);
      }

      final rect = RRect.fromRectAndCorners(
        Rect.fromLTWH(x, y, barW, barH),
        topLeft: const Radius.circular(4),
        topRight: const Radius.circular(4),
      );
      canvas.drawRRect(rect, Paint()..color = const Color(0xFF8B5CF6));

      if (isLast) {
        final tipX = x + barW / 2;
        final tipY = y - 56.0;
        final tipRect = RRect.fromRectAndRadius(
          Rect.fromLTWH(tipX - 48, tipY, 96, 44),
          const Radius.circular(6),
        );
        canvas.drawRRect(tipRect, Paint()..color = Colors.white..style = PaintingStyle.fill);
        canvas.drawRRect(tipRect, Paint()..color = Colors.grey[300]!..style = PaintingStyle.stroke..strokeWidth = 1);

        final dateTp = TextPainter(
          text: TextSpan(
            text: revenues[i].date,
            style: const TextStyle(fontSize: 10, color: Colors.black87, fontWeight: FontWeight.bold),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        dateTp.paint(canvas, Offset(tipX - dateTp.width / 2, tipY + 4));

        final orderTp = TextPainter(
          text: TextSpan(
            text: 'عدد الطلبات : ${revenues[i].ordersCount}',
            style: const TextStyle(fontSize: 10, color: Color(0xFF8B5CF6), fontWeight: FontWeight.bold),
          ),
          textDirection: TextDirection.rtl,
        )..layout();
        orderTp.paint(canvas, Offset(tipX - orderTp.width / 2, tipY + 22));
      }

      final dateTp = TextPainter(
        text: TextSpan(
          text: revenues[i].date.substring(5),
          style: const TextStyle(fontSize: 9, color: Colors.grey),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      dateTp.paint(canvas, Offset(x + barW / 2 - dateTp.width / 2, chartH + 6));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
}

// ─── Pie Chart for Payment Methods ───────────────────────────────────────────

class PaymentPieChart extends StatelessWidget {
  final List<SharedPaymentMethodStat> payments;

  const PaymentPieChart({super.key, required this.payments});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE2E8F0)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'توزيع طرق الدفع',
            style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 20),
          Center(
            child: SizedBox(
              width: 200,
              height: 200,
              child: CustomPaint(
                painter: _PiePainter(payments),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: payments.map((p) => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 10, height: 10, decoration: BoxDecoration(color: p.color, shape: BoxShape.circle)),
                const SizedBox(width: 4),
                Text('${p.methodName} (${p.percentage.toInt()}%)',
                    style: const TextStyle(fontFamily: 'Cairo', fontSize: 11, color: Colors.black54)),
              ],
            )).toList(),
          ),
        ],
      ),
    );
  }
}

class _PiePainter extends CustomPainter {
  final List<SharedPaymentMethodStat> payments;
  _PiePainter(this.payments);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width, size.height) / 2 - 10;

    double startAngle = -pi / 2;
    for (final p in payments) {
      final sweep = 2 * pi * (p.percentage / 100);
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweep,
        true,
        Paint()..color = p.color..style = PaintingStyle.fill,
      );
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweep,
        true,
        Paint()..color = Colors.white..style = PaintingStyle.stroke..strokeWidth = 2,
      );
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => true;
}

// ─── Payment Stats Bars ───────────────────────────────────────────────────────

class PaymentStatsList extends StatelessWidget {
  final List<SharedPaymentMethodStat> payments;

  const PaymentStatsList({super.key, required this.payments});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE2E8F0)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'إحصائيات طرق الدفع',
            style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 16),
          ...payments.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(p.methodName,
                            style: const TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold, fontSize: 13)),
                        Text('${p.orderCount} طلب',
                            style: const TextStyle(fontFamily: 'Cairo', fontSize: 12, color: Colors.black54)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: p.percentage / 100,
                        minHeight: 6,
                        backgroundColor: Colors.grey[100],
                        valueColor: AlwaysStoppedAnimation<Color>(p.color),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
