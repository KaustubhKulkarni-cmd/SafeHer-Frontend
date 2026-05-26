import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../screens/routes_screen.dart';
import '../screens/guardians_screen.dart';
import '../screens/sos_screen.dart';
import '../screens/ai_chat_screen.dart';
import '../screens/about_screen.dart';
import '../main.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.kBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16),
              _buildHeader(context),
              const SizedBox(height: 20),
              _buildHeroCard(context),
              const SizedBox(height: 16),
              _buildQuickSosBanner(context),
              SizedBox(height: 24),
              Text('Features', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: context.kText, letterSpacing: -0.3)),
              SizedBox(height: 12),
              _buildFeaturesGrid(context),
              SizedBox(height: 28),
              Text('Recent Activity', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: context.kText, letterSpacing: -0.3)),
              SizedBox(height: 16),
              _buildActivityTimeline(),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset('assets/logo.png', width: 40, height: 40),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: context.kText, letterSpacing: -0.5),
                  children: const [
                    TextSpan(text: 'SafeHer '),
                    TextSpan(text: 'AI', style: TextStyle(color: kPink)),
                  ],
                ),
              ),
              SizedBox(height: 2),
              Text('Your safety companion', style: TextStyle(color: context.kSubtext, fontSize: 13)),
            ],
          ),
        ],
      ),
      const Spacer(),
      GestureDetector(
        onTap: () {
          themeNotifier.value = context.isDarkMode ? ThemeMode.light : ThemeMode.dark;
        },
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: context.kCard,
            shape: BoxShape.circle,
            border: Border.all(color: context.isDarkMode ? Colors.white10 : Colors.grey.shade100),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: Offset(0, 2))],
          ),
          child: Icon(context.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded, color: context.kText, size: 20),
        ),
      ),
      SizedBox(width: 8),
      GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()));
        },
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: context.kCard,
            shape: BoxShape.circle,
            border: Border.all(color: context.isDarkMode ? Colors.white10 : Colors.grey.shade100),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: Offset(0, 2))],
          ),
          child: Icon(Icons.info_outline_rounded, color: context.kText, size: 20),
        ),
      ),
      SizedBox(width: 8),
      PopupMenuButton<String>(
        offset: Offset(0, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        color: context.kCard,
        elevation: 8,
        constraints: BoxConstraints(maxWidth: 320),
        itemBuilder: (context) => [
          PopupMenuItem(
            enabled: false,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Notifications', style: TextStyle(fontWeight: FontWeight.bold, color: context.kText, fontSize: 16)),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: Color(0xFFFF3B30).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                  child: Text('3 New', style: TextStyle(color: Color(0xFFFF3B30), fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          const PopupMenuDivider(),
          PopupMenuItem(
            child: _buildNotificationItem(context, Icons.shield_rounded, Color(0xFFFF4D8D), 'Area Alert', 'You are entering a low safety zone. Stay alert.'),
          ),
          PopupMenuItem(
            child: _buildNotificationItem(context, Icons.people_alt_rounded, Color(0xFF7B2FBE), 'Guardian Update', 'Mom has safely reached Home.'),
          ),
          PopupMenuItem(
            child: _buildNotificationItem(context, Icons.battery_alert_rounded, Color(0xFFFF3B30), 'Battery Warning', 'Battery below 15%. Last location shared.'),
          ),
        ],
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: context.kCard,
            shape: BoxShape.circle,
            border: Border.all(color: context.isDarkMode ? Colors.white10 : Colors.grey.shade100),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: Offset(0, 2))],
          ),
          child: Stack(alignment: Alignment.center, children: [
            Icon(Icons.notifications_none_rounded, color: context.kText, size: 22),
            Positioned(
              right: 12,
              top: 12,
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: Color(0xFFFF3B30),
                  shape: BoxShape.circle,
                  border: Border.all(color: context.kCard, width: 1.5),
                ),
              ),
            ),
          ]),
        ),
      ),
    ]);
  }

  Widget _buildNotificationItem(BuildContext context, IconData icon, Color color, String title, String subtitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
          child: Icon(icon, color: color, size: 16),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: context.kText)),
              SizedBox(height: 2),
              Text(subtitle, style: TextStyle(fontSize: 11, color: context.kSubtext)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: kHeroGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: kPink.withOpacity(0.3), blurRadius: 24, offset: Offset(0, 8)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white.withOpacity(0.3)),
                ),
                child: Row(children: [
                  Icon(Icons.shield_rounded, color: Colors.white, size: 14),
                  SizedBox(width: 6),
                  Text("You're Safe", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 12)),
                ]),
              ),
            ),
          ),
          const Spacer(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(Icons.circle, color: Color(0xFF34C759), size: 8),
                SizedBox(width: 4),
                Text('Live', style: TextStyle(color: Colors.black, fontSize: 11, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ]),
        SizedBox(height: 20),
        Text('Good evening, Sarah', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
        SizedBox(height: 4),
        Text('All safety features are active.', style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 13)),
      ]),
    );
  }

  Widget _buildQuickSosBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: context.kCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kPink.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(color: kPink.withOpacity(0.08), blurRadius: 16, offset: Offset(0, 4)),
        ],
      ),
      child: Row(children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(shape: BoxShape.circle, gradient: kPinkPurpleGradient),
          child: Icon(Icons.sos_rounded, color: Colors.white, size: 20),
        ),
        SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Quick SOS', style: TextStyle(color: context.kText, fontSize: 15, fontWeight: FontWeight.w800)),
            Text('Tap to alert contacts', style: TextStyle(color: context.kSubtext, fontSize: 12)),
          ]),
        ),
        Container(
          padding: EdgeInsets.all(6),
          decoration: BoxDecoration(color: kLightPink, shape: BoxShape.circle),
          child: Icon(Icons.chevron_right_rounded, color: kPink, size: 20),
        ),
      ]),
    );
  }

  Widget _buildFeaturesGrid(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _FeatureCard(
            icon: Icons.local_police_rounded,
            color: Color(0xFFFF4D8D),
            title: 'Emergency',
            subtitle: 'One-tap alert',
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SosScreen()));
            },
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _FeatureCard(
            icon: Icons.chat_bubble_rounded,
            color: Color(0xFF7B2FBE),
            title: 'AI Assistant',
            subtitle: 'Safety guide',
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AiChatScreen()));
            },
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _FeatureCard(
            icon: Icons.people_alt_rounded,
            color: Color(0xFFFF4D8D),
            title: 'Guardians',
            subtitle: 'Manage circle',
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const GuardiansScreen()));
            },
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _FeatureCard(
            icon: Icons.route_rounded,
            color: Color(0xFF7B2FBE),
            title: 'Safe Routes',
            subtitle: 'Smart map',
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const RoutesScreen()));
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActivityTimeline() {
    return Column(
      children: [
        _TimelineItem(
          icon: Icons.location_on_rounded,
          color: kPink,
          title: 'Location shared with Mom',
          time: '2 min ago',
          isFirst: true,
        ),
        _TimelineItem(
          icon: Icons.route_rounded,
          color: kPurple,
          title: 'Safe route to Home saved',
          time: '1 hr ago',
        ),
        _TimelineItem(
          icon: Icons.chat_bubble_rounded,
          color: Color(0xFF34C759),
          title: 'AI safety tip received',
          time: '3 hrs ago',
          isLast: true,
        ),
      ],
    );
  }
}

// ─── Interactive Feature Card ─────────────────────────────────────────────────
class _FeatureCard extends StatefulWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  _FeatureCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        if (widget.onTap != null) widget.onTap!();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: Duration(milliseconds: 100),
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.kCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: context.isDarkMode ? Colors.white10 : Colors.white),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 16,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: widget.color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(widget.icon, color: widget.color, size: 24),
              ),
              SizedBox(height: 12),
              Text(widget.title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: context.kText)),
              SizedBox(height: 2),
              Text(widget.subtitle, style: TextStyle(fontSize: 11, color: context.kSubtext)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Compact Timeline Item ────────────────────────────────────────────────────
class _TimelineItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String time;
  final bool isFirst;
  final bool isLast;

  _TimelineItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.time,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 32,
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(color: color.withOpacity(0.12), shape: BoxShape.circle),
                  child: Icon(icon, color: color, size: 14),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: color.withOpacity(0.2),
                      margin: EdgeInsets.symmetric(vertical: 4),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Container(
              margin: EdgeInsets.only(bottom: 16),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: context.kCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: context.isDarkMode ? Colors.white10 : Colors.grey.shade100),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 8, offset: Offset(0, 2))],
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                    child: Icon(icon, size: 16, color: color),
                  ),
                  SizedBox(width: 12),
                  Expanded(child: Text(title, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.kText))),
                  Text(time, style: TextStyle(fontSize: 11, color: context.kSubtext)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
