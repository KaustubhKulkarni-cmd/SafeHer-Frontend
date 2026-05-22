// import 'dart:async';
// import 'package:flutter/material.dart';
// import '../theme/app_theme.dart';

// class AiChatScreen extends StatefulWidget {
//   const AiChatScreen({super.key});

//   @override
//   State<AiChatScreen> createState() => _AiChatScreenState();
// }

// class _AiChatScreenState extends State<AiChatScreen> {
//   final _ctrl = TextEditingController();
//   final _scroll = ScrollController();
//   bool _typing = false;

//   final List<_Message> _msgs = [
//     _Message(
//       text: "Hi Sarah! 👋 I'm your AI safety assistant. How can I help you stay safe today?",
//       isBot: true,
//     ),
//   ];

//   static const _suggestions = [
//     (Icons.shield_outlined, 'Night safety tips'),
//     (Icons.location_on_outlined, 'Is this area safe?'),
//     (Icons.fitness_center_outlined, 'Self-defense tips'),
//     (Icons.route_outlined, 'Safe routes nearby'),
//   ];

//   void _send(String text) {
//     if (text.trim().isEmpty) return;
//     setState(() {
//       _msgs.add(_Message(text: text, isBot: false));
//       _typing = true;
//     });
//     _ctrl.clear();
//     _scrollToBottom();

//     Future.delayed(const Duration(milliseconds: 1400), () {
//       if (!mounted) return;
//       setState(() {
//         _typing = false;
//         _msgs.add(_Message(
//           text: "That's a great concern! Here are some safety tips to help you stay secure...",
//           isBot: true,
//         ));
//       });
//       _scrollToBottom();
//     });
//   }

//   void _scrollToBottom() {
//     Future.delayed(const Duration(milliseconds: 100), () {
//       if (_scroll.hasClients) {
//         _scroll.animateTo(
//           _scroll.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _ctrl.dispose();
//     _scroll.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: kBg,
//       body: SafeArea(
//         child: Column(children: [
//           _buildHeader(),
//           Expanded(
//             child: ListView.builder(
//               controller: _scroll,
//               padding: const EdgeInsets.all(16),
//               itemCount: _msgs.length + (_typing ? 1 : 0),
//               itemBuilder: (_, i) {
//                 if (_typing && i == _msgs.length) return const _TypingBubble();
//                 return _ChatBubble(message: _msgs[i]);
//               },
//             ),
//           ),
//           _buildSuggestions(),
//           _buildInputBar(),
//         ]),
//       ),
//     );
//   }

//   Widget _buildHeader() {
//     return Container(
//       padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
//       color: Colors.white,
//       child: Row(children: [
//         const Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: kText),
//         const SizedBox(width: 14),
//         Container(
//           width: 40,
//           height: 40,
//           decoration: const BoxDecoration(shape: BoxShape.circle, gradient: kPinkPurpleGradient),
//           child: const Icon(Icons.smart_toy_rounded, color: Colors.white, size: 20),
//         ),
//         const SizedBox(width: 12),
//         const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//           Text('SafeHer AI',
//               style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: kText)),
//           Text('Always here for you',
//               style: TextStyle(fontSize: 12, color: kSubtext)),
//         ]),
//       ]),
//     );
//   }

//   Widget _buildSuggestions() {
//     return SizedBox(
//       height: 44,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         itemCount: _suggestions.length,
//         separatorBuilder: (_, __) => const SizedBox(width: 8),
//         itemBuilder: (_, i) {
//           final s = _suggestions[i];
//           return GestureDetector(
//             onTap: () => _send(s.$2),
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
//               decoration: BoxDecoration(
//                 color: kLightPurple,
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Row(mainAxisSize: MainAxisSize.min, children: [
//                 Icon(s.$1, size: 14, color: kPurple),
//                 const SizedBox(width: 6),
//                 Text(s.$2,
//                     style: const TextStyle(
//                         fontSize: 12, color: kPurple, fontWeight: FontWeight.w500)),
//               ]),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildInputBar() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
//       child: Container(
//         decoration: BoxDecoration(
//           color: const Color(0xFFF0ECF8),
//           borderRadius: BorderRadius.circular(30),
//         ),
//         child: Row(children: [
//           Expanded(
//             child: TextField(
//               controller: _ctrl,
//               decoration: const InputDecoration(
//                 hintText: 'Ask me anything about safety...',
//                 hintStyle: TextStyle(color: kSubtext, fontSize: 14),
//                 border: InputBorder.none,
//                 contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
//               ),
//               onSubmitted: _send,
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.only(right: 6),
//             child: GestureDetector(
//               onTap: () => _send(_ctrl.text),
//               child: Container(
//                 width: 40,
//                 height: 40,
//                 decoration: const BoxDecoration(
//                     shape: BoxShape.circle, gradient: kPinkPurpleGradient),
//                 child: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
//               ),
//             ),
//           ),
//         ]),
//       ),
//     );
//   }
// }

// // ─── Message Model ────────────────────────────────────────────────────────────
// class _Message {
//   final String text;
//   final bool isBot;
//   _Message({required this.text, required this.isBot});
// }

// // ─── Chat Bubble ──────────────────────────────────────────────────────────────
// class _ChatBubble extends StatelessWidget {
//   final _Message message;

//   const _ChatBubble({required this.message});

//   @override
//   Widget build(BuildContext context) {
//     final isBot = message.isBot;
//     return Align(
//       alignment: isBot ? Alignment.centerLeft : Alignment.centerRight,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         decoration: BoxDecoration(
//           color: isBot ? Colors.white : kPurple,
//           borderRadius: BorderRadius.only(
//             topLeft: const Radius.circular(18),
//             topRight: const Radius.circular(18),
//             bottomLeft: Radius.circular(isBot ? 4 : 18),
//             bottomRight: Radius.circular(isBot ? 18 : 4),
//           ),
//           boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
//         ),
//         child: Text(
//           message.text,
//           style: TextStyle(
//             fontSize: 14,
//             color: isBot ? kText : Colors.white,
//             height: 1.4,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─── Typing Indicator ─────────────────────────────────────────────────────────
// class _TypingBubble extends StatefulWidget {
//   const _TypingBubble();

//   @override
//   State<_TypingBubble> createState() => _TypingBubbleState();
// }

// class _TypingBubbleState extends State<_TypingBubble>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _c;

//   @override
//   void initState() {
//     super.initState();
//     _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))
//       ..repeat(reverse: true);
//   }

//   @override
//   void dispose() {
//     _c.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Align(
//       alignment: Alignment.centerLeft,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: const BorderRadius.only(
//             topLeft: Radius.circular(18),
//             topRight: Radius.circular(18),
//             bottomRight: Radius.circular(18),
//             bottomLeft: Radius.circular(4),
//           ),
//           boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)],
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: List.generate(3, (i) {
//             return AnimatedBuilder(
//               animation: _c,
//               builder: (_, __) => Container(
//                 margin: const EdgeInsets.symmetric(horizontal: 3),
//                 width: 8,
//                 height: 8,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: kPurple.withOpacity(
//                     0.3 + 0.7 * ((_c.value + i * 0.33) % 1.0),
//                   ),
//                 ),
//               ),
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'sos_screen.dart';

import '../theme/app_theme.dart';

class AiChatScreen extends StatefulWidget {
  const AiChatScreen({super.key});

  @override
  State<AiChatScreen> createState() => _AiChatScreenState();
}
// Future<String> _getLocationName(double lat, double lng) async {
//   try {

//     List<Placemark> placemarks =
//         await placemarkFromCoordinates(lat, lng);

//     if (placemarks.isEmpty) {
//       return "Unknown location";
//     }

//     Placemark place = placemarks.first;

//     String locality = place.locality ?? "";
//     String city = place.subAdministrativeArea ?? "";
//     String state = place.administrativeArea ?? "";

//     // build readable location
//     String location = "";

//     if (locality.isNotEmpty) location += locality;
//     if (city.isNotEmpty) location += ", $city";
//     if (state.isNotEmpty) location += ", $state";

//     if (location.isEmpty) {
//       return "Location unavailable";
//     }

//     return location;

//   } catch (e) {

//     print("GEOCODING ERROR: $e");

//     return "Location unavailable";
//   }
// }
Future<String> _getLocationName(double lat, double lng) async {

  try {

    List<Placemark> placemarks =
        await placemarkFromCoordinates(lat, lng);

    if (placemarks.isNotEmpty) {

      Placemark place = placemarks.first;

      String locality = place.locality ?? "";
      String state = place.administrativeArea ?? "";

      if (locality.isNotEmpty || state.isNotEmpty) {
        return "$locality, $state";
      }

    }

  } catch (e) {
    print("GEOCODING ERROR: $e");
  }

  // fallback
  return "Lat: ${lat.toStringAsFixed(4)}, Lng: ${lng.toStringAsFixed(4)}";
}

class _AiChatScreenState extends State<AiChatScreen> {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();
  bool _typing = false;

  final List<_Message> _msgs = [
    _Message(
      text:
          "Hi Sarah! 👋 I'm your AI safety assistant. How can I help you stay safe today?",
      isBot: true,
    ),
  ];

  static const _suggestions = [
    (Icons.shield_outlined, 'Night safety tips'),
    (Icons.location_on_outlined, 'Is this area safe?'),
    (Icons.fitness_center_outlined, 'Self-defense tips'),
    (Icons.route_outlined, 'Safe routes nearby'),
  ];

  // Future<String> _askAI(String message) async {
  //   final response = await http.post(
  //     Uri.parse("http://10.0.2.2:5000/api/chat"),
  //     headers: {"Content-Type": "application/json"},
  //     body: jsonEncode({"message": message}),
  //   );

  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);
  //     return data["reply"];
  //   } else {
  //     throw Exception("AI request failed");
  //   }
  // }
// Future<String> _askAI(String message, double lat, double lng) async {

//   final response = await http.post(
//     Uri.parse("http://127.0.0.1:5000/api/chat"),
//     headers: {"Content-Type": "application/json"},
//     body: jsonEncode({
//       "message": message,
//       "lat": lat,
//       "lng": lng
//     }),
//   );

//   final data = jsonDecode(response.body);

//   return data["reply"];
// }

// Future<String> _askAI(String message, double lat, double lng) async {

//   final response = await http.post(
//     Uri.parse("http://127.0.0.1:5000/api/chat"),
//     headers: {"Content-Type": "application/json"},
//     body: jsonEncode({
//       "message": message,
//       "lat": lat,
//       "lng": lng
//     }),
//   );

//   print("STATUS: ${response.statusCode}");
//   print("BODY: ${response.body}");

//   if (response.statusCode == 200) {
//     final data = jsonDecode(response.body);
//     return data["reply"];
//   } else {
//     throw Exception("Backend error");
//   }
// }
  bool _isTrackingActive = false;
  String _activeSessionId = "";
  String _trackingDestination = "";
  Timer? _trackingTimer;

  void _startLocationUpdates() {
    _trackingTimer?.cancel();
    _trackingTimer = Timer.periodic(const Duration(seconds: 15), (timer) async {
      if (!_isTrackingActive || _activeSessionId.isEmpty) {
        timer.cancel();
        return;
      }
      try {
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
        await http.post(
          Uri.parse("http://127.0.0.1:5000/api/monitoring/update"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "user_id": "gZjd2nm5MKPF20xJll9srBfoVao1",
            "session_id": _activeSessionId,
            "lat": position.latitude,
            "lon": position.longitude,
            "safety_score": 100.0,
          }),
        );
        print("[ChatCompanion] Sent tracking coordinate update: ${position.latitude}, ${position.longitude}");
      } catch (e) {
        print("Error sending chatbot tracking update: $e");
      }
    });
  }

  Future<void> _stopChatbotTracking() async {
    if (!_isTrackingActive) return;
    try {
      await http.post(
        Uri.parse("http://127.0.0.1:5000/api/monitoring/complete"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "user_id": "gZjd2nm5MKPF20xJll9srBfoVao1",
          "session_id": _activeSessionId,
          "rating": 5,
          "feedback_text": "Monitored via Agentic Chatbot companion.",
          "route_details": {
            "name": "Walk Monitored by Chatbot",
            "safety_score": 100.0,
            "distance": 0.0,
            "duration": 0.0,
            "start_suburb": "Chatbot Session",
            "end_suburb": _trackingDestination.isNotEmpty ? _trackingDestination : "Destination"
          }
        }),
      );
      _trackingTimer?.cancel();
      setState(() {
        _isTrackingActive = false;
        _activeSessionId = "";
        _msgs.add(_Message(
          text: "Tracking session stopped. Glad you made it safely! 💖",
          isBot: true,
        ));
      });
    } catch (e) {
      print("Error stopping chat tracking: $e");
    }
  }

  void _handleChatbotAction(String action, Map<String, dynamic> parameters) {
    if (action == "ADD_GUARDIAN") {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Trusted Guardian added successfully!"),
          backgroundColor: Colors.green,
        ),
      );
    } else if (action == "START_TRACKING") {
      final sessId = parameters["session_id"]?.toString() ?? "";
      final dest = parameters["destination"]?.toString() ?? "";
      setState(() {
        _isTrackingActive = true;
        _activeSessionId = sessId;
        _trackingDestination = dest;
      });
      _startLocationUpdates();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Journey tracking active to: ${dest.isNotEmpty ? dest : 'your destination'}!"),
          backgroundColor: kPurple,
        ),
      );
    } else if (action == "ALERT_GUARDIANS") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SosScreen()),
      );
    }
  }

  Future<Map<String, dynamic>> _askAI(String message, double lat, double lng) async {
    final response = await http.post(
      Uri.parse("http://127.0.0.1:5000/api/chat"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "user_id": "gZjd2nm5MKPF20xJll9srBfoVao1",
        "message": message,
        "lat": lat,
        "lng": lng
      }),
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data is Map<String, dynamic> ? data : {"reply": response.body, "action": "NONE"};
    } else {
      throw Exception("Backend error");
    }
  }

  void _send(String text) async {
    print("SEND BUTTON PRESSED");

    if (text.trim().isEmpty) return;
    setState(() {
      _msgs.add(_Message(text: text, isBot: false));
      _typing = true;
    });

    _ctrl.clear();
    _scrollToBottom();

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      double lat = position.latitude;
      double lng = position.longitude;

      String locationName = await _getLocationName(lat, lng);

      final res = await _askAI(text, lat, lng);
      final reply = res["reply"]?.toString() ?? "SafeHer AI returned no response.";
      final action = res["action"]?.toString() ?? "NONE";
      final parameters = res["parameters"] is Map ? Map<String, dynamic>.from(res["parameters"]) : <String, dynamic>{};

      if (!mounted) return;

      setState(() {
        _typing = false;

        _msgs.add(_Message(
          text: "📍 Your current location: $locationName",
          isBot: true,
        ));

        _msgs.add(_Message(text: reply, isBot: true));
      });

      _handleChatbotAction(action, parameters);

    } catch (e) {
      print("AI ERROR: $e");
      if (!mounted) return;
      setState(() {
        _typing = false;
        _msgs.add(_Message(
          text: "Sorry, I couldn't connect to SafeHer AI.",
          isBot: true,
        ));
      });
    }

    _scrollToBottom();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _trackingTimer?.cancel();
    _ctrl.dispose();
    _scroll.dispose();
    super.dispose();
  }


  Widget _buildTrackingBanner() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [kPurple, Color(0xFF8E2DE2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: kPurple.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const _PulseIndicator(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Companion Tracking Active',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _trackingDestination.isNotEmpty
                      ? 'Destination: $_trackingDestination'
                      : 'Monitoring your path...',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: _stopChatbotTracking,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: kPurple,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text(
              "I'm Safe",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Column(children: [
          _buildHeader(),
          if (_isTrackingActive) _buildTrackingBanner(),
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(16),
              itemCount: _msgs.length + (_typing ? 1 : 0),
              itemBuilder: (_, i) {
                if (_typing && i == _msgs.length) {
                  return const _TypingBubble();
                }
                return _ChatBubble(message: _msgs[i]);
              },
            ),
          ),
          _buildSuggestions(),
          _buildInputBar(),
        ]),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
      color: Colors.white,
      child: Row(children: [
        const Icon(Icons.arrow_back_ios_new_rounded,
            size: 16, color: kText),
        const SizedBox(width: 14),
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
              shape: BoxShape.circle, gradient: kPinkPurpleGradient),
          child: const Icon(Icons.smart_toy_rounded,
              color: Colors.white, size: 20),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SafeHer AI',
                style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: kText)),
            Text('Always here for you',
                style: TextStyle(fontSize: 12, color: kSubtext)),
          ],
        ),
      ]),
    );
  }

  Widget _buildSuggestions() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _suggestions.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final s = _suggestions[i];
          return GestureDetector(
            onTap: () => _send(s.$2),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: kLightPurple,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(s.$1, size: 14, color: kPurple),
                const SizedBox(width: 6),
                Text(s.$2,
                    style: const TextStyle(
                        fontSize: 12,
                        color: kPurple,
                        fontWeight: FontWeight.w500)),
              ]),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF0ECF8),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(children: [
          Expanded(
            child: TextField(
              controller: _ctrl,
              decoration: const InputDecoration(
                hintText: 'Ask me anything about safety...',
                hintStyle: TextStyle(color: kSubtext, fontSize: 14),
                border: InputBorder.none,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              ),
              onSubmitted: _send,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: GestureDetector(
              onTap: () => _send(_ctrl.text),
              child: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: kPinkPurpleGradient),
                child: const Icon(Icons.send_rounded,
                    color: Colors.white, size: 18),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _Message {
  final String text;
  final bool isBot;
  _Message({required this.text, required this.isBot});
}

class _ChatBubble extends StatelessWidget {
  final _Message message;

  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isBot = message.isBot;

    return Align(
      alignment:
          isBot ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75),
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isBot ? Colors.white : kPurple,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(isBot ? 4 : 18),
            bottomRight: Radius.circular(isBot ? 18 : 4),
          ),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.06), blurRadius: 8)
          ],
        ),
        child: Text(
          message.text,
          style: TextStyle(
            fontSize: 14,
            color: isBot ? kText : Colors.white,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}

class _TypingBubble extends StatefulWidget {
  const _TypingBubble();

  @override
  State<_TypingBubble> createState() => _TypingBubbleState();
}

class _TypingBubbleState extends State<_TypingBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
            bottomRight: Radius.circular(18),
            bottomLeft: Radius.circular(4),
          ),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.06), blurRadius: 8)
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            return AnimatedBuilder(
              animation: _c,
              builder: (_, __) => Container(
                margin:
                    const EdgeInsets.symmetric(horizontal: 3),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kPurple.withOpacity(
                    0.3 + 0.7 * ((_c.value + i * 0.33) % 1.0),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _PulseIndicator extends StatefulWidget {
  const _PulseIndicator();

  @override
  State<_PulseIndicator> createState() => _PulseIndicatorState();
}

class _PulseIndicatorState extends State<_PulseIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.2 * (1 - _controller.value)),
              ),
            ),
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.4 * (1 - _controller.value)),
              ),
            ),
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.greenAccent,
              ),
            ),
          ],
        );
      },
    );
  }
}

