import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BottomNavBar extends StatelessWidget {
  final int current;
  final ValueChanged<int> onTap;

  const BottomNavBar({super.key, required this.current, required this.onTap});

  static const _items = [
    (Icons.home_outlined, Icons.home_rounded, 'Home'),
    (Icons.shield_outlined, Icons.shield_rounded, 'SOS'),
    (Icons.chat_bubble_outline_rounded, Icons.chat_bubble_rounded, 'AI Chat'),
    (Icons.people_outline_rounded, Icons.people_rounded, 'Guardians'),
    (Icons.history_toggle_off_rounded, Icons.history_rounded, 'History'),
    (Icons.route_outlined, Icons.route_rounded, 'Routes'),
    (Icons.map_outlined, Icons.map_rounded, 'Heatmap'),
  ];

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.85),
            border: Border(top: BorderSide(color: Colors.white.withOpacity(0.5), width: 1)),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: Offset(0, -4)),
            ],
          ),
          child: SafeArea(
            child: SizedBox(
              height: 60, // Reduced height
              child: Row(
                children: List.generate(_items.length, (i) {
                  final sel = current == i;
                  final isHome = i == 0;

                  return Expanded(
                    child: InkWell(
                      onTap: () => onTap(i),
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isHome && sel)
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                gradient: kPinkPurpleGradient,
                                borderRadius: BorderRadius.circular(14),
                                boxShadow: [
                                  BoxShadow(
                                    color: kPink.withOpacity(0.4),
                                    blurRadius: 8,
                                    offset: Offset(0, 4),
                                  )
                                ],
                              ),
                              child: Icon(_items[i].$2, color: Colors.white, size: 22),
                            )
                          else ...[
                            AnimatedContainer(
                              duration: Duration(milliseconds: 200),
                              transform: Matrix4.translationValues(0, sel ? -2 : 0, 0),
                              child: Icon(
                                sel ? _items[i].$2 : _items[i].$1,
                                size: 22,
                                color: sel ? kPink : context.kSubtext,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              _items[i].$3,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: sel ? FontWeight.w600 : FontWeight.w400,
                                color: sel ? kPink : context.kSubtext,
                              ),
                            ),
                            if (sel && !isHome) ...[
                              SizedBox(height: 2),
                              Container(
                                width: 4,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: kPink,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ]
                          ],
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
