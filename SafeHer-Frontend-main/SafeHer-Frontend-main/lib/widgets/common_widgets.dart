import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ─── Back Button Header ───────────────────────────────────────────────────────
class PageHeader extends StatelessWidget {
  final String title;
  final List<Widget>? actions;

  const PageHeader({super.key, required this.title, this.actions});

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.canPop(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(children: [
        if (canPop) ...[
          GestureDetector(
            onTap: () => Navigator.maybePop(context),
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black.withOpacity(0.05)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0, 4))],
              ),
              child: Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: context.kText),
            ),
          ),
          SizedBox(width: 14),
        ],
        Text(title, style: context.kHeadline),
        const Spacer(),
        if (actions != null) ...actions!,
      ]),
    );
  }
}

// ─── Gradient Circle Avatar ───────────────────────────────────────────────────
class GradientAvatar extends StatelessWidget {
  final String letter;
  final double size;

  const GradientAvatar({super.key, required this.letter, this.size = 44});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle, 
        gradient: kPinkPurpleGradient,
        boxShadow: [
          BoxShadow(color: kPink.withOpacity(0.3), blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: Center(
        child: Text(
          letter,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: size * 0.4),
        ),
      ),
    );
  }
}

// ─── Animated Gradient Button ─────────────────────────────────────────────────
class GradientButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final double? width;
  final EdgeInsets? padding;

  const GradientButton({
    super.key,
    required this.label,
    required this.onTap,
    this.width,
    this.padding,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.96 : 1.0,
        duration: Duration(milliseconds: 100),
        child: Container(
          width: widget.width ?? double.infinity,
          padding: widget.padding ?? EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            gradient: kPinkPurpleGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              if (!_isPressed)
                BoxShadow(color: kAccentGlow, blurRadius: 16, offset: Offset(0, 6)),
            ],
          ),
          child: Center(
            child: Text(
              widget.label, 
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16, letterSpacing: 0.2),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Animated Outline Button ──────────────────────────────────────────────────
class OutlineActionButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const OutlineActionButton({super.key, required this.label, required this.onTap});

  @override
  State<OutlineActionButton> createState() => _OutlineActionButtonState();
}

class _OutlineActionButtonState extends State<OutlineActionButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.96 : 1.0,
        duration: Duration(milliseconds: 100),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          decoration: BoxDecoration(
            color: _isPressed ? Colors.grey.shade50 : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300, width: 1.2),
            boxShadow: [
              if (!_isPressed)
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: Offset(0, 2)),
            ],
          ),
          child: Text(
            widget.label, 
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: context.kText),
          ),
        ),
      ),
    );
  }
}

// ─── Pill Tag ─────────────────────────────────────────────────────────────────
class PillTag extends StatelessWidget {
  final String label;
  final Color? bg;
  final Color? fg;

  const PillTag(this.label, {super.key, this.bg, this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg ?? kLightPurple,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label, style: TextStyle(fontSize: 11, color: fg ?? kPurple, fontWeight: FontWeight.w600)),
    );
  }
}

// ─── Animated Quick Action Card ───────────────────────────────────────────────
class QuickActionCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback? onTap;

  const QuickActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    this.onTap,
  });

  @override
  State<QuickActionCard> createState() => _QuickActionCardState();
}

class _QuickActionCardState extends State<QuickActionCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: context.kCard,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: widget.color.withOpacity(0.2)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(_isHovered ? 0.08 : 0.03), 
                blurRadius: _isHovered ? 20 : 12, 
                offset: Offset(0, _isHovered ? 8 : 4),
              ),
            ],
          ),
          child: Row(children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(color: widget.color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: Icon(widget.icon, color: widget.color, size: 20),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(widget.title, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: widget.color)),
                Text(widget.subtitle, style: context.kCaption.copyWith(color: widget.color.withOpacity(0.7))),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

// ─── Map Preview Card (Glassmorphism) ─────────────────────────────────────────
class MapPreviewCard extends StatelessWidget {
  final String address;
  final double height;

  const MapPreviewCard({super.key, this.address = '123 Main Street, Downtown', this.height = 180});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: kMapGradient, 
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 16, offset: Offset(0, 6))],
      ),
      child: Stack(children: [
        Positioned(top: 20, left: 20, child: _Dot(14, Color(0xFF9B59B6))),
        Positioned(top: 30, right: 30, child: _Dot(10, kPink.withOpacity(0.5))),
        Positioned(bottom: 30, right: 60, child: _Dot(10, Color(0xFF9B59B6).withOpacity(0.4))),
        
        // Glass Overlay
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: Container(
              color: Colors.white.withOpacity(0.2),
              child: Center(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle, 
                      gradient: kPinkPurpleGradient,
                      boxShadow: [BoxShadow(color: kPink.withOpacity(0.4), blurRadius: 12, offset: Offset(0, 4))],
                    ),
                    child: Icon(Icons.location_on_rounded, color: Colors.white, size: 24),
                  ),
                  SizedBox(height: 12),
                  Text('Your Location', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: context.kText)),
                  Text(address, style: TextStyle(color: Color(0xFF4A4A5A), fontSize: 12)),
                ]),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

class _Dot extends StatelessWidget {
  final double size;
  final Color color;
  const _Dot(this.size, this.color);

  @override
  Widget build(BuildContext context) =>
      Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, color: color));
}
