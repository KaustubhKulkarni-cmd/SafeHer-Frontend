import 'dart:async';
import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import '../src/api_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

enum SosState { idle, countdown, sent }

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> with TickerProviderStateMixin {
  SosState _state = SosState.idle;
  int _countdown = 3;
  Timer? _timer;
  LatLng? currentLocation;
  
  late final AnimationController _pulseCtrl;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1500),
    )..repeat(reverse: true);
    _pulse = CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOutSine);
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _timer?.cancel();
    super.dispose();
  }

  Future<void> triggerSOS(double lon, double lat) async {
    final url = Uri.parse('$kBackendBaseUrl$kEmergencySosPath');
    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"user_id": "123462782984", "lat": lat, "lon": lon}),
      );
      print("SOS Response: ${response.body}");

      // Parse response and surface sms_results to the user
      try {
        final Map<String, dynamic> data = jsonDecode(response.body);
        if (data.containsKey('sms_results')) {
          final List smsResults = data['sms_results'];
          _showSmsResultsDialog(smsResults);
        }
      } catch (e) {
        print('Failed to parse SOS response JSON: $e');
      }
    } catch (e) {
      print("SOS Error: $e");
    }
  }

  void _showSmsResultsDialog(List smsResults) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('SOS Delivery Status'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: smsResults.length,
            itemBuilder: (_, i) {
              final r = smsResults[i] as Map<String, dynamic>;
              final to = r['to'] ?? r['phone'] ?? 'unknown';
              final status = r['status'] ?? (r['success'] == true ? 'sent' : 'failed');
              final error = r['error'];
              return ListTile(
                title: Text(to.toString()),
                subtitle: Text(error != null ? 'Error: $error' : 'Status: $status'),
                leading: Icon(status == 'queued' || status == 'sent' ? Icons.check_circle_outline : Icons.error_outline, color: status == 'queued' || status == 'sent' ? Colors.green : Colors.red),
              );
            },
          ),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('Close'))],
      ),
    );
  }

  Future<LatLng?> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) return null;

    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    return LatLng(position.latitude, position.longitude);
  }

  void _startCountdown() async {
    LatLng? location = await getCurrentLocation();
    if (location == null) {
      print("Location not available");
      return;
    }
    currentLocation = location;

    setState(() {
      _state = SosState.countdown;
      _countdown = 3;
    });

    _timer = Timer.periodic(Duration(seconds: 1), (t) {
      setState(() => _countdown--);
      if (_countdown <= 0) {
        t.cancel();
        triggerSOS(currentLocation!.longitude, currentLocation!.latitude);
        setState(() => _state = SosState.sent);
      }
    });
  }

  void _cancel() {
    _timer?.cancel();
    setState(() => _state = SosState.idle);
  }

  void _reset() => setState(() => _state = SosState.idle);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.kBg,
      body: SafeArea(
        child: Column(children: [
          const PageHeader(title: 'Emergency SOS'),
          
          Expanded(
            child: Center(
              child: AnimatedSwitcher(
                duration: Duration(milliseconds: 400),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: KeyedSubtree(
                  key: ValueKey(_state),
                  child: switch (_state) {
                    SosState.idle => _IdleView(pulse: _pulse, onTrigger: _startCountdown),
                    SosState.countdown => _CountdownView(count: _countdown, onCancel: _cancel),
                    SosState.sent => _SentView(onReset: _reset),
                  },
                ),
              ),
            ),
          ),
          
          // Bottom Actions
          Container(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Trusted Contacts Status (Mocked)
                if (_state == SosState.idle)
                  Container(
                    margin: EdgeInsets.only(bottom: 24),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: context.kCard,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle_rounded, color: Color(0xFF34C759), size: 18),
                        SizedBox(width: 8),
                        Text('3 Guardians active & ready', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: context.kText)),
                      ],
                    ),
                  ),
                  
                Row(children: [
                  Expanded(
                    child: QuickActionCard(
                      icon: Icons.phone_rounded,
                      title: 'Call 911',
                      subtitle: 'Emergency',
                      color: Color(0xFFE74C3C),
                    ),
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    child: QuickActionCard(
                      icon: Icons.chat_bubble_outline_rounded,
                      title: 'Silent SOS',
                      subtitle: 'Text alert',
                      color: kPurple,
                    ),
                  ),
                ]),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}

// ─── Idle State ───────────────────────────────────────────────────────────────
class _IdleView extends StatelessWidget {
  final Animation<double> pulse;
  final VoidCallback onTrigger;

  const _IdleView({required this.pulse, required this.onTrigger});

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      GestureDetector(
        onTap: onTrigger,
        onLongPress: onTrigger,
        child: AnimatedBuilder(
          animation: pulse,
          builder: (_, __) => Stack(alignment: Alignment.center, children: [
            // Outer Glow
            Container(
              width: 280 + 30 * pulse.value,
              height: 280 + 30 * pulse.value,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kPink.withOpacity(0.04),
              ),
            ),
            // Middle Glow
            Container(
              width: 220 + 20 * pulse.value,
              height: 220 + 20 * pulse.value,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: kPink.withOpacity(0.08),
                boxShadow: [BoxShadow(color: kPink.withOpacity(0.1), blurRadius: 40)],
              ),
            ),
            // Inner Button
            Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: kPinkPurpleGradient,
                boxShadow: [
                  BoxShadow(color: kPink.withOpacity(0.5), blurRadius: 30, offset: Offset(0, 10)),
                ],
              ),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.fingerprint_rounded, color: Colors.white, size: 50),
                SizedBox(height: 8),
                Text('SOS', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: 2)),
              ]),
            ),
          ]),
        ),
      ),
      SizedBox(height: 40),
      Text(
        'Tap or hold to instantly alert\nyour trusted contacts and local authorities.',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 14, color: context.kSubtext, height: 1.5),
      ),
    ]);
  }
}

// ─── Countdown State ──────────────────────────────────────────────────────────
class _CountdownView extends StatelessWidget {
  final int count;
  final VoidCallback onCancel;

  const _CountdownView({required this.count, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 180,
            height: 180,
            child: CircularProgressIndicator(
              value: count / 3,
              strokeWidth: 8,
              backgroundColor: Colors.grey.shade200,
              color: Color(0xFFE74C3C),
            ),
          ),
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [BoxShadow(color: Color(0xFFE74C3C).withOpacity(0.2), blurRadius: 20)],
            ),
            child: Center(
              child: Text(
                '$count',
                style: TextStyle(fontSize: 70, fontWeight: FontWeight.w800, color: Color(0xFFE74C3C)),
              ),
            ),
          ),
        ],
      ),
      SizedBox(height: 32),
      Text('Sending alert in...', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFE74C3C))),
      SizedBox(height: 32),
      OutlineActionButton(label: 'Cancel', onTap: onCancel),
    ]);
  }
}

// ─── Sent State ───────────────────────────────────────────────────────────────
class _SentView extends StatelessWidget {
  final VoidCallback onReset;

  const _SentView({required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFFE74C3C).withOpacity(0.1),
        ),
        child: Center(
          child: Icon(Icons.campaign_rounded, size: 70, color: Color(0xFFE74C3C)),
        ),
      ),
      SizedBox(height: 32),
      Text('Alert Broadcasted!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFFE74C3C))),
      SizedBox(height: 12),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 40),
        child: Text(
          'Your location and live audio are being shared with your trusted contacts and emergency services.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14, color: context.kSubtext, height: 1.5),
        ),
      ),
      SizedBox(height: 40),
      OutlineActionButton(label: "I'm Safe Now", onTap: onReset),
    ]);
  }
}
