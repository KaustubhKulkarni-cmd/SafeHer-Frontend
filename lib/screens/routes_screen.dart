import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class RoutesScreen extends StatelessWidget {
  const RoutesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Column(children: [
          const PageHeader(title: 'Safe Routes'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _buildInputCard(),
                const SizedBox(height: 16),
                _buildRoutePreview(),
                const SizedBox(height: 20),
                const Text('Suggested Routes', style: kTitle),
                const SizedBox(height: 12),
                _SafestRouteCard(
                  name: 'Via Main Street',
                  time: '12 min',
                  distance: '1.2 km',
                  safetyPct: 92,
                  tags: const ['Well-lit', 'CCTV'],
                ),
                const SizedBox(height: 12),
                _RouteCard(
                  name: 'Via Park Avenue',
                  time: '15 min',
                  distance: '1.5 km',
                  safetyPct: 78,
                  tags: const ['Busy Street', 'Lit'],
                ),
                const SizedBox(height: 12),
                _RouteCard(
                  name: 'Via Back Road',
                  time: '10 min',
                  distance: '0.9 km',
                  safetyPct: 55,
                  tags: const ['Shortcut'],
                ),
                const SizedBox(height: 20),
              ]),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _buildInputCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: kCardDecoration,
      child: Column(children: [
        _RouteInputRow(dotColor: kPink, hint: 'Current Location'),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
          child: Divider(color: kLightPurple, thickness: 1),
        ),
        _RouteInputRow(dotColor: kPurple, hint: 'Where are you going?'),
      ]),
    );
  }

  Widget _buildRoutePreview() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        gradient: kMapGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(children: [
        CustomPaint(size: Size.infinite, painter: _DashedRoutePainter()),
        const Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.near_me_rounded, color: kPurple, size: 32),
            SizedBox(height: 8),
            Text('Route preview',
                style: TextStyle(color: kSubtext, fontSize: 14, fontWeight: FontWeight.w500)),
          ]),
        ),
      ]),
    );
  }
}

// ─── Route Input Row ──────────────────────────────────────────────────────────
class _RouteInputRow extends StatelessWidget {
  final Color dotColor;
  final String hint;

  const _RouteInputRow({required this.dotColor, required this.hint});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(shape: BoxShape.circle, color: dotColor),
      ),
      const SizedBox(width: 14),
      Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: kBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(hint, style: kCaption),
        ),
      ),
    ]);
  }
}

// ─── Safest Route Card (with badge) ──────────────────────────────────────────
class _SafestRouteCard extends StatelessWidget {
  final String name;
  final String time;
  final String distance;
  final int safetyPct;
  final List<String> tags;

  const _SafestRouteCard({
    required this.name,
    required this.time,
    required this.distance,
    required this.safetyPct,
    required this.tags,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(clipBehavior: Clip.none, children: [
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: kPink.withOpacity(0.3), width: 1.5),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12)],
        ),
        child: _RouteCardContent(
          name: name,
          time: time,
          distance: distance,
          safetyPct: safetyPct,
          tags: tags,
        ),
      ),
      Positioned(
        top: -1,
        right: 20,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: const BoxDecoration(
            gradient: kPinkPurpleGradient,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12),
            ),
          ),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.star_rounded, color: Colors.white, size: 14),
            SizedBox(width: 4),
            Text('Safest',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
          ]),
        ),
      ),
    ]);
  }
}

// ─── Regular Route Card ───────────────────────────────────────────────────────
class _RouteCard extends StatelessWidget {
  final String name;
  final String time;
  final String distance;
  final int safetyPct;
  final List<String> tags;

  const _RouteCard({
    required this.name,
    required this.time,
    required this.distance,
    required this.safetyPct,
    required this.tags,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: kCardDecoration,
      child: _RouteCardContent(
        name: name,
        time: time,
        distance: distance,
        safetyPct: safetyPct,
        tags: tags,
      ),
    );
  }
}

// ─── Route Card Content ───────────────────────────────────────────────────────
class _RouteCardContent extends StatelessWidget {
  final String name;
  final String time;
  final String distance;
  final int safetyPct;
  final List<String> tags;

  const _RouteCardContent({
    required this.name,
    required this.time,
    required this.distance,
    required this.safetyPct,
    required this.tags,
  });

  Color get _safetyColor {
    if (safetyPct >= 80) return const Color(0xFF27AE60);
    if (safetyPct >= 60) return const Color(0xFFF39C12);
    return const Color(0xFFE74C3C);
  }

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        const Icon(Icons.route_rounded, color: kText, size: 22),
        const SizedBox(width: 10),
        Text(name,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: kText)),
        const Spacer(),
        Text('$safetyPct%',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: _safetyColor)),
      ]),
      const SizedBox(height: 8),
      Row(children: [
        const Icon(Icons.access_time_rounded, size: 15, color: kSubtext),
        const SizedBox(width: 5),
        Text(time, style: kCaption),
        const SizedBox(width: 14),
        Text(distance, style: kCaption),
      ]),
      const SizedBox(height: 10),
      Wrap(spacing: 8, children: tags.map((t) => PillTag(t)).toList()),
    ]);
  }
}

// ─── Dashed Route Painter ─────────────────────────────────────────────────────
class _DashedRoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = kPink.withOpacity(0.4)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(size.width * 0.1, size.height * 0.7)
      ..cubicTo(
        size.width * 0.3, size.height * 0.3,
        size.width * 0.6, size.height * 0.7,
        size.width * 0.9, size.height * 0.3,
      );

    const dashLen = 8.0;
    const gapLen = 6.0;

    for (final metric in path.computeMetrics()) {
      double d = 0;
      while (d < metric.length) {
        final end = (d + dashLen).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(d, end), paint);
        d += dashLen + gapLen;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}
