// import 'package:flutter/material.dart';
// import '../theme/app_theme.dart';
// import '../widgets/common_widgets.dart';

// class RoutesScreen extends StatelessWidget {
//   const RoutesScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: context.kBg,
//       body: SafeArea(
//         child: Column(children: [
//           const PageHeader(title: 'Safe Routes'),
//           Expanded(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.all(20),
//               child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                 _buildInputCard(),
//                 SizedBox(height: 16),
//                 _buildRoutePreview(),
//                 SizedBox(height: 20),
//                 Text('Suggested Routes', style: context.kTitle),
//                 SizedBox(height: 12),
//                 _SafestRouteCard(
//                   name: 'Via Main Street',
//                   time: '12 min',
//                   distance: '1.2 km',
//                   safetyPct: 92,
//                   tags: const ['Well-lit', 'CCTV'],
//                 ),
//                 SizedBox(height: 12),
//                 _RouteCard(
//                   name: 'Via Park Avenue',
//                   time: '15 min',
//                   distance: '1.5 km',
//                   safetyPct: 78,
//                   tags: const ['Busy Street', 'Lit'],
//                 ),
//                 SizedBox(height: 12),
//                 _RouteCard(
//                   name: 'Via Back Road',
//                   time: '10 min',
//                   distance: '0.9 km',
//                   safetyPct: 55,
//                   tags: const ['Shortcut'],
//                 ),
//                 SizedBox(height: 20),
//               ]),
//             ),
//           ),
//         ]),
//       ),
//     );
//   }

//   Widget _buildInputCard() {
//     return Container(
//       padding: EdgeInsets.all(16),
//       decoration: context.kCardDecoration,
//       child: Column(children: [
//         _RouteInputRow(dotColor: kPink, hint: 'Current Location'),
//         Padding(
//           padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
//           child: Divider(color: kLightPurple, thickness: 1),
//         ),
//         _RouteInputRow(dotColor: kPurple, hint: 'Where are you going?'),
//       ]),
//     );
//   }

//   Widget _buildRoutePreview() {
//     return Container(
//       height: 180,
//       decoration: BoxDecoration(
//         gradient: kMapGradient,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Stack(children: [
//         CustomPaint(size: Size.infinite, painter: _DashedRoutePainter()),
//         Center(
//           child: Column(mainAxisSize: MainAxisSize.min, children: [
//             Icon(Icons.near_me_rounded, color: kPurple, size: 32),
//             SizedBox(height: 8),
//             Text('Route preview',
//                 style: TextStyle(color: context.kSubtext, fontSize: 14, fontWeight: FontWeight.w500)),
//           ]),
//         ),
//       ]),
//     );
//   }
// }

// // ─── Route Input Row ──────────────────────────────────────────────────────────
// class _RouteInputRow extends StatelessWidget {
//   final Color dotColor;
//   final String hint;

//   const _RouteInputRow({required this.dotColor, required this.hint});

//   @override
//   Widget build(BuildContext context) {
//     return Row(children: [
//       Container(
//         width: 12,
//         height: 12,
//         decoration: BoxDecoration(shape: BoxShape.circle, color: dotColor),
//       ),
//       SizedBox(width: 14),
//       Expanded(
//         child: Container(
//           padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//           decoration: BoxDecoration(
//             color: context.kBg,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Text(hint, style: context.kCaption),
//         ),
//       ),
//     ]);
//   }
// }

// // ─── Safest Route Card (with badge) ──────────────────────────────────────────
// class _SafestRouteCard extends StatelessWidget {
//   final String name;
//   final String time;
//   final String distance;
//   final int safetyPct;
//   final List<String> tags;

//   const _SafestRouteCard({
//     required this.name,
//     required this.time,
//     required this.distance,
//     required this.safetyPct,
//     required this.tags,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Stack(clipBehavior: Clip.none, children: [
//       Container(
//         padding: EdgeInsets.all(18),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(18),
//           border: Border.all(color: kPink.withOpacity(0.3), width: 1.5),
//           boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12)],
//         ),
//         child: _RouteCardContent(
//           name: name,
//           time: time,
//           distance: distance,
//           safetyPct: safetyPct,
//           tags: tags,
//         ),
//       ),
//       Positioned(
//         top: -1,
//         right: 20,
//         child: Container(
//           padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
//           decoration: BoxDecoration(
//             gradient: kPinkPurpleGradient,
//             borderRadius: BorderRadius.only(
//               bottomLeft: Radius.circular(12),
//               bottomRight: Radius.circular(12),
//             ),
//           ),
//           child: Row(mainAxisSize: MainAxisSize.min, children: [
//             Icon(Icons.star_rounded, color: Colors.white, size: 14),
//             SizedBox(width: 4),
//             Text('Safest',
//                 style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
//           ]),
//         ),
//       ),
//     ]);
//   }
// }

// // ─── Regular Route Card ───────────────────────────────────────────────────────
// class _RouteCard extends StatelessWidget {
//   final String name;
//   final String time;
//   final String distance;
//   final int safetyPct;
//   final List<String> tags;

//   const _RouteCard({
//     required this.name,
//     required this.time,
//     required this.distance,
//     required this.safetyPct,
//     required this.tags,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(18),
//       decoration: context.kCardDecoration,
//       child: _RouteCardContent(
//         name: name,
//         time: time,
//         distance: distance,
//         safetyPct: safetyPct,
//         tags: tags,
//       ),
//     );
//   }
// }

// // ─── Route Card Content ───────────────────────────────────────────────────────
// class _RouteCardContent extends StatelessWidget {
//   final String name;
//   final String time;
//   final String distance;
//   final int safetyPct;
//   final List<String> tags;

//   const _RouteCardContent({
//     required this.name,
//     required this.time,
//     required this.distance,
//     required this.safetyPct,
//     required this.tags,
//   });

//   Color get _safetyColor {
//     if (safetyPct >= 80) return Color(0xFF27AE60);
//     if (safetyPct >= 60) return Color(0xFFF39C12);
//     return Color(0xFFE74C3C);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//       Row(children: [
//         Icon(Icons.route_rounded, color: context.kText, size: 22),
//         SizedBox(width: 10),
//         Text(name,
//             style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: context.kText)),
//         const Spacer(),
//         Text('$safetyPct%',
//             style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: _safetyColor)),
//       ]),
//       SizedBox(height: 8),
//       Row(children: [
//         Icon(Icons.access_time_rounded, size: 15, color: context.kSubtext),
//         SizedBox(width: 5),
//         Text(time, style: context.kCaption),
//         SizedBox(width: 14),
//         Text(distance, style: context.kCaption),
//       ]),
//       SizedBox(height: 10),
//       Wrap(spacing: 8, children: tags.map((t) => PillTag(t)).toList()),
//     ]);
//   }
// }

// // ─── Dashed Route Painter ─────────────────────────────────────────────────────
// class _DashedRoutePainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = kPink.withOpacity(0.4)
//       ..strokeWidth = 2
//       ..style = PaintingStyle.stroke;

//     final path = Path()
//       ..moveTo(size.width * 0.1, size.height * 0.7)
//       ..cubicTo(
//         size.width * 0.3, size.height * 0.3,
//         size.width * 0.6, size.height * 0.7,
//         size.width * 0.9, size.height * 0.3,
//       );

//     const dashLen = 8.0;
//     const gapLen = 6.0;

//     for (final metric in path.computeMetrics()) {
//       double d = 0;
//       while (d < metric.length) {
//         final end = (d + dashLen).clamp(0.0, metric.length);
//         canvas.drawPath(metric.extractPath(d, end), paint);
//         d += dashLen + gapLen;
//       }
//     }
//   }

//   @override
//   bool shouldRepaint(covariant CustomPainter _) => false;
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// import '../theme/app_theme.dart';
// import '../widgets/common_widgets.dart';

// class RoutesScreen extends StatefulWidget {
//   const RoutesScreen({super.key});

//   @override
//   State<RoutesScreen> createState() => _RoutesScreenState();
// }

// class _RoutesScreenState extends State<RoutesScreen> {

//   List<LatLng> routePoints = [];

//   final LatLng startLocation = LatLng(18.5204, 73.8567);
//   final LatLng endLocation = LatLng(18.5314, 73.8446);

//   @override
//   void initState() {
//     super.initState();
//     loadRoute();
//   }

//   Future loadRoute() async {

//     try {

//       final response = await http.post(
//         Uri.parse("https://safeher-backend-ywcs.onrender.com/get-route"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "start_lat": startLocation.latitude,
//           "start_lng": startLocation.longitude,
//           "end_lat": endLocation.latitude,
//           "end_lng": endLocation.longitude
//         }),
//       );

//       var data = jsonDecode(response.body);

//       List coords = data["route"];

//       setState(() {
//         routePoints = coords
//             .map((c) => LatLng(c[1], c[0]))
//             .toList();
//       });

//     } catch (e) {
//       print("Route fetch error: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: context.kBg,
//       body: SafeArea(
//         child: Column(children: [

//           const PageHeader(title: 'Safe Routes'),

//           Expanded(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [

//                   _buildInputCard(),

//                   SizedBox(height: 16),

//                   _buildRoutePreview(),

//                   SizedBox(height: 20),

//                   Text('Suggested Routes', style: context.kTitle),

//                   SizedBox(height: 12),

//                   const _SafestRouteCard(
//                     name: 'Safest Route',
//                     time: '12 min',
//                     distance: '1.2 km',
//                     safetyPct: 92,
//                     tags: ['Well-lit', 'CCTV'],
//                   ),

//                   SizedBox(height: 12),

//                   const _RouteCard(
//                     name: 'Alternate Route',
//                     time: '15 min',
//                     distance: '1.5 km',
//                     safetyPct: 78,
//                     tags: ['Busy Street', 'Lit'],
//                   ),

//                   SizedBox(height: 12),

//                   const _RouteCard(
//                     name: 'Shortest Route',
//                     time: '10 min',
//                     distance: '0.9 km',
//                     safetyPct: 55,
//                     tags: ['Shortcut'],
//                   ),

//                 ],
//               ),
//             ),
//           ),
//         ]),
//       ),
//     );
//   }

//   Widget _buildInputCard() {
//     return Container(
//       padding: EdgeInsets.all(16),
//       decoration: context.kCardDecoration,
//       child: Column(children: [

//         _RouteInputRow(dotColor: kPink, hint: 'Current Location'),

//         Padding(
//           padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
//           child: Divider(color: kLightPurple, thickness: 1),
//         ),

//         _RouteInputRow(dotColor: kPurple, hint: 'Where are you going?'),

//       ]),
//     );
//   }

//   Widget _buildRoutePreview() {
//     return Container(
//       height: 250,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: FlutterMap(
//           options: MapOptions(
//             initialCenter: startLocation,
//             initialZoom: 14,
//           ),
//           children: [

//             TileLayer(
//               urlTemplate:
//               "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//             ),

//             MarkerLayer(
//               markers: [

//                 Marker(
//                   point: startLocation,
//                   width: 40,
//                   height: 40,
//                   child: Icon(Icons.my_location, color: Colors.blue),
//                 ),

//                 Marker(
//                   point: endLocation,
//                   width: 40,
//                   height: 40,
//                   child: Icon(Icons.location_on, color: Colors.red),
//                 ),

//               ],
//             ),

//             PolylineLayer(
//               polylines: [

//                 Polyline(
//                   points: routePoints,
//                   strokeWidth: 5,
//                   color: Colors.pink,
//                 ),

//               ],
//             ),

//           ],
//         ),
//       ),
//     );
//   }
// }

// class _RouteInputRow extends StatelessWidget {
//   final Color dotColor;
//   final String hint;

//   const _RouteInputRow({required this.dotColor, required this.hint});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           width: 12,
//           height: 12,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: dotColor,
//           ),
//         ),
//         SizedBox(width: 14),
//         Expanded(
//           child: Container(
//             padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//             decoration: BoxDecoration(
//               color: context.kBg,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Text(hint, style: context.kCaption),
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _RouteCard extends StatelessWidget {
//   final String name;
//   final String time;
//   final String distance;
//   final int safetyPct;
//   final List<String> tags;

//   const _RouteCard({
//     required this.name,
//     required this.time,
//     required this.distance,
//     required this.safetyPct,
//     required this.tags,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(18),
//       decoration: context.kCardDecoration,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(Icons.route_rounded, color: context.kText),
//               SizedBox(width: 10),
//               Text(name, style: context.kTitle),
//               const Spacer(),
//               Text("$safetyPct%"),
//             ],
//           ),
//           SizedBox(height: 6),
//           Text("$time • $distance"),
//         ],
//       ),
//     );
//   }
// }

// class _SafestRouteCard extends StatelessWidget {
//   final String name;
//   final String time;
//   final String distance;
//   final int safetyPct;
//   final List<String> tags;

//   const _SafestRouteCard({
//     required this.name,
//     required this.time,
//     required this.distance,
//     required this.safetyPct,
//     required this.tags,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         _RouteCard(
//           name: name,
//           time: time,
//           distance: distance,
//           safetyPct: safetyPct,
//           tags: tags,
//         ),
//         Positioned(
//           right: 10,
//           top: 0,
//           child: Container(
//             padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//             decoration: BoxDecoration(
//               color: Colors.pink,
//               borderRadius: BorderRadius.all(Radius.circular(10)),
//             ),
//             child: Text(
//               "Safest",
//               style: TextStyle(color: Colors.white, fontSize: 12),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// import '../theme/app_theme.dart';
// import '../widgets/common_widgets.dart';

// class RoutesScreen extends StatefulWidget {
//   const RoutesScreen({super.key});

//   @override
//   State<RoutesScreen> createState() => _RoutesScreenState();
// }

// class _RoutesScreenState extends State<RoutesScreen> {

//   LatLng? currentLocation;

//   final TextEditingController destinationController = TextEditingController();
//   List<LatLng> routePoints = [];

//   @override
//   void initState() {
//     super.initState();
//     getCurrentLocation();
//   }

//   Future getCurrentLocation() async {

//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

//     if (!serviceEnabled) {
//       return;
//     }

//     LocationPermission permission =
//         await Geolocator.requestPermission();

//     Position position =
//         await Geolocator.getCurrentPosition(
//             desiredAccuracy: LocationAccuracy.high);

//     setState(() {
//       currentLocation =
//           LatLng(position.latitude, position.longitude);
//     });

//     loadRoute();
//   }

//   Future loadRoute() async {

//     if (currentLocation == null) return;

//     try {

//       final response = await http.post(
//         Uri.parse("https://safeher-backend-ywcs.onrender.com/api/get-route"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "start_lat": currentLocation!.latitude,
//           "start_lng": currentLocation!.longitude,
//           "end_lat": destination.latitude,
//           "end_lng": destination.longitude
//         }),
//       );

//       var data = jsonDecode(response.body);

//       List coords = data["route"];

//       setState(() {
//         routePoints =
//             coords.map((c) => LatLng(c[1], c[0])).toList();
//       });

//     } catch (e) {
//       print("Route error: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(
//       backgroundColor: context.kBg,

//       body: SafeArea(
//         child: Column(
//           children: [

//             const PageHeader(title: 'Safe Routes'),

//             Expanded(
//               child: Padding(
//                 padding: EdgeInsets.all(20),
//                 child: Column(
//                   children: [

//                     _buildRoutePreview(),

//                     SizedBox(height: 16),

//                     ElevatedButton.icon(
//                       onPressed: loadRoute,
//                       icon: Icon(Icons.navigation),
//                       label: Text("Get Directions"),
//                     ),

//                   ],
//                 ),
//               ),
//             ),

//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildRoutePreview() {

//     if (currentLocation == null) {
//       return Center(
//         child: CircularProgressIndicator(),
//       );
//     }

//     return Container(
//       height: 320,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),

//         child: FlutterMap(

//           options: MapOptions(
//             initialCenter: currentLocation!,
//             initialZoom: 15,
//           ),

//           children: [

//             TileLayer(
//               urlTemplate:
//                   "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//             ),

//             MarkerLayer(
//               markers: [

//                 Marker(
//                   point: currentLocation!,
//                   width: 40,
//                   height: 40,
//                   child: Icon(
//                     Icons.my_location,
//                     color: Colors.blue,
//                     size: 35,
//                   ),
//                 ),

//                 Marker(
//                   point: destination,
//                   width: 40,
//                   height: 40,
//                   child: Icon(
//                     Icons.location_on,
//                     color: Colors.red,
//                     size: 35,
//                   ),
//                 ),

//               ],
//             ),

//             PolylineLayer(
//               polylines: [
//                 Polyline(
//                   points: routePoints,
//                   strokeWidth: 5,
//                   color: Colors.pink,
//                 )
//               ],
//             ),

//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';

import '../src/api_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class RoutesScreen extends StatefulWidget {
  const RoutesScreen({super.key});

  @override
  State<RoutesScreen> createState() => _RoutesScreenState();
}

class _RoutesScreenState extends State<RoutesScreen> {
  LatLng? currentLocation;
  LatLng? sourceLocation;
  LatLng? destination;

  final TextEditingController sourceController = TextEditingController();
  final TextEditingController destinationController = TextEditingController();

  List<LatLng> routePoints = [];
  List<dynamic> routes = [];
  int selectedRouteIndex = 0;

  bool loadingRoute = false;
  bool loadingCrime = false;
  Map<String, dynamic>? crimeSummary;

  // Live Location Safety Score variables
  double? currentSafetyScore;
  String? currentSafetyRating;
  String? currentSuburb;
  Timer? _liveSafetyTimer;

  // Active Route Safety Agent states
  bool isTracking = false;
  String? activeSessionId;
  Timer? _trackingTimer;
  Timer? _countdownTimer;
  int _countdownSeconds = 300;
  bool _isSafetyCheckActive = false;

  final MapController _mapController = MapController();

  void _zoomIn() {
    try {
      final currentZoom = _mapController.camera.zoom;
      _mapController.move(_mapController.camera.center, currentZoom + 1);
    } catch (e) {
      print("Zoom in error: $e");
    }
  }

  void _zoomOut() {
    try {
      final currentZoom = _mapController.camera.zoom;
      _mapController.move(_mapController.camera.center, currentZoom - 1);
    } catch (e) {
      print("Zoom out error: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    sourceController.text = "Current Location";
    getCurrentLocation();
  }

  @override
  void dispose() {
    _liveSafetyTimer?.cancel();
    _trackingTimer?.cancel();
    _countdownTimer?.cancel();
    sourceController.dispose();
    destinationController.dispose();
    super.dispose();
  }

  void startTripMonitoring() async {
    if (currentLocation == null) return;
    
    final sessId = DateTime.now().millisecondsSinceEpoch.toString();
    setState(() {
      isTracking = true;
      activeSessionId = sessId;
      _isSafetyCheckActive = false;
    });

    try {
      final selectedRoute = routes[selectedRouteIndex];
      final response = await http.post(
        Uri.parse("https://safeher-backend-ywcs.onrender.com/api/monitoring/start"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "user_id": "gZjd2nm5MKPF20xJll9srBfoVao1",
          "session_id": sessId,
          "lat": currentLocation!.latitude,
          "lon": currentLocation!.longitude,
          "safety_score": currentSafetyScore ?? 100.0,
          "route_details": {
            "name": selectedRoute["name"] ?? "Route",
            "safety_score": selectedRoute["safety_score"] ?? 100.0,
            "distance": selectedRoute["distance"] ?? 0.0,
            "duration": selectedRoute["duration"] ?? 0.0,
            "suburbs": [currentSuburb ?? "Unknown"]
          }
        }),
      );
      print("Monitoring started: ${response.body}");
    } catch (e) {
      print("Error starting monitoring: $e");
    }

    _trackingTimer?.cancel();
    _trackingTimer = Timer.periodic(Duration(seconds: 12), (timer) async {
      if (!isTracking) return;
      
      try {
        Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );
        setState(() {
          currentLocation = LatLng(position.latitude, position.longitude);
        });
        
        await fetchLiveSafetyScore();
      } catch (e) {
        print("Error getting position: $e");
      }

      if (currentLocation == null) return;

      try {
        final response = await http.post(
          Uri.parse("https://safeher-backend-ywcs.onrender.com/api/monitoring/update"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "user_id": "gZjd2nm5MKPF20xJll9srBfoVao1",
            "session_id": activeSessionId,
            "lat": currentLocation!.latitude,
            "lon": currentLocation!.longitude,
            "safety_score": currentSafetyScore ?? 100.0,
          }),
        );

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final bool showSafeCheck = data["show_safe_check"] ?? false;
          final String status = data["status"] ?? "active";

          if (status == "emergency") {
            _trackingTimer?.cancel();
            _countdownTimer?.cancel();
            setState(() {
              _isSafetyCheckActive = false;
            });
            showEmergencyTriggeredDialog();
          } else if (showSafeCheck && !_isSafetyCheckActive) {
            triggerSafetyCheck();
          }
        }
      } catch (e) {
        print("Error updating monitoring: $e");
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("✨ Premium Safety Agent Monitoring Activated!"),
        backgroundColor: kPurple,
      ),
    );
  }

  void triggerSafetyCheck() {
    setState(() {
      _isSafetyCheckActive = true;
      _countdownSeconds = 300;
    });

    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_countdownSeconds > 0) {
        setState(() {
          _countdownSeconds--;
        });
      } else {
        timer.cancel();
      }
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            Timer.periodic(Duration(seconds: 1), (t) {
              if (!mounted || !_isSafetyCheckActive) {
                t.cancel();
                return;
              }
              setDialogState(() {});
            });

            final minutes = _countdownSeconds ~/ 60;
            final seconds = _countdownSeconds % 60;
            final timeStr = "$minutes:${seconds.toString().padLeft(2, '0')}";

            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: Center(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xFFFDF2F2),
                        shape: BoxShape.circle,
                        border: Border.all(color: Color(0xFFFDE8E8), width: 4),
                      ),
                      child: Icon(
                        Icons.shield_outlined,
                        color: Color(0xFFE74C3C),
                        size: 40,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Are you safe?",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: context.kText,
                      ),
                    ),
                  ],
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "We noticed either a low safety score area or a movement anomaly.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: context.kSubtext, fontSize: 14),
                  ),
                  SizedBox(height: 16),
                  Text(
                    timeStr,
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFFE74C3C),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Remaining to confirm safety",
                    style: context.kCaption,
                  ),
                ],
              ),
              actions: [
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () async {
                          try {
                            await http.post(
                              Uri.parse("https://safeher-backend-ywcs.onrender.com/api/monitoring/respond-safe"),
                              headers: {"Content-Type": "application/json"},
                              body: jsonEncode({
                                "user_id": "gZjd2nm5MKPF20xJll9srBfoVao1",
                                "session_id": activeSessionId,
                              }),
                            );
                          } catch (e) {
                            print("Error responding safe: $e");
                          }
                          
                          _countdownTimer?.cancel();
                          setState(() {
                            _isSafetyCheckActive = false;
                          });
                          Navigator.of(dialogContext).pop();
                        },
                        child: Text(
                          "Yes, I am Safe",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () {
                          triggerManualSOS();
                          Navigator.of(dialogContext).pop();
                        },
                        child: Text(
                          "No, Trigger SOS Now",
                          style: TextStyle(
                            color: Color(0xFFE74C3C),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }

  void showEmergencyTriggeredDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Center(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFF0F0),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.warning_amber_rounded,
                    color: Color(0xFFE74C3C),
                    size: 44,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  "SOS ALERT TRIGGERED",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE74C3C),
                  ),
                ),
              ],
            ),
          ),
          content: Text(
            "Your trusted contacts have been alerted via SMS with your real-time coordinates. Emergency services are being notified.",
            textAlign: TextAlign.center,
            style: TextStyle(color: context.kText, fontSize: 14),
          ),
          actions: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.kText,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text("OK"),
              ),
            ),
          ],
        );
      },
    );
  }

  void triggerManualSOS() async {
    _trackingTimer?.cancel();
    _countdownTimer?.cancel();
    setState(() {
      _isSafetyCheckActive = false;
      isTracking = false;
    });

    try {
      await http.post(
        Uri.parse('$kBackendBaseUrl$kEmergencySosPath'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "user_id": "gZjd2nm5MKPF20xJll9srBfoVao1",
          "lat": currentLocation?.latitude ?? 18.5204,
          "lon": currentLocation?.longitude ?? 73.8567,
        }),
      );
      showEmergencyTriggeredDialog();
    } catch (e) {
      print("Error triggering manual SOS: $e");
    }
  }

  void finishTripMonitoring() {
    _trackingTimer?.cancel();
    _countdownTimer?.cancel();
    setState(() {
      _isSafetyCheckActive = false;
    });

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext bc) {
        int selectedRating = 5;
        final TextEditingController feedbackController = TextEditingController();

        return StatefulBuilder(
          builder: (BuildContext context, setSheetState) {
            return Container(
              padding: EdgeInsets.only(
                top: 24,
                left: 24,
                right: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 50,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Trip Completed! 🌸",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: context.kText,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Your feedback helps the SafeHer Learning Agent suggest safer routes for everyone.",
                    style: TextStyle(color: context.kSubtext, fontSize: 13),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Rate this Route's Safety",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: context.kText),
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      final starVal = index + 1;
                      return IconButton(
                        icon: Icon(
                          starVal <= selectedRating ? Icons.star_rounded : Icons.star_border_rounded,
                          color: Colors.amber,
                          size: 38,
                        ),
                        onPressed: () {
                          setSheetState(() {
                            selectedRating = starVal;
                          });
                        },
                      );
                    }),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Describe any safety hazards (e.g. poor lighting, harassment, road closed)",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: context.kText),
                  ),
                  SizedBox(height: 10),
                  TextField(
                    controller: feedbackController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: "Write your review here...",
                      filled: true,
                      fillColor: context.kBg,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPink,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () async {
                        final comment = feedbackController.text.trim();
                        final selectedRoute = routes[selectedRouteIndex];

                        try {
                          await http.post(
                            Uri.parse("https://safeher-backend-ywcs.onrender.com/api/monitoring/complete"),
                            headers: {"Content-Type": "application/json"},
                            body: jsonEncode({
                              "user_id": "gZjd2nm5MKPF20xJll9srBfoVao1",
                              "session_id": activeSessionId,
                              "rating": selectedRating,
                              "feedback_text": comment,
                              "route_details": {
                                "name": selectedRoute["name"] ?? "Route",
                                "safety_score": selectedRoute["safety_score"] ?? 100.0,
                                "distance": selectedRoute["distance"] ?? 0.0,
                                "duration": selectedRoute["duration"] ?? 0.0,
                                "start_suburb": currentSuburb ?? "Start suburb",
                                "end_suburb": destinationController.text,
                              }
                            }),
                          );
                        } catch (e) {
                          print("Error submitting feedback: $e");
                        }

                        setState(() {
                          isTracking = false;
                          activeSessionId = null;
                        });

                        Navigator.of(bc).pop();

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("💖 Thank you! Feedback processed by SafeHer AI Agent."),
                            backgroundColor: Colors.green,
                          ),
                        );
                      },
                      child: Text(
                        "Submit Feedback",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ─────────────────────────────────────────
  // Get Live Location
  // ─────────────────────────────────────────
  Future getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) return;

    await Geolocator.requestPermission();

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      currentLocation = LatLng(position.latitude, position.longitude);
      if (sourceController.text == "Current Location" ||
          sourceController.text.isEmpty) {
        sourceLocation = currentLocation;
        sourceController.text = "Current Location";
      }
    });

    startLiveSafetyTracking();
  }

  // ─────────────────────────────────────────
  // Live Safety tracking scheduler
  // ─────────────────────────────────────────
  void startLiveSafetyTracking() {
    _liveSafetyTimer?.cancel();

    // Initial immediate fetch
    fetchLiveSafetyScore();

    // Periodically fetch safety score every 10 seconds
    _liveSafetyTimer = Timer.periodic(Duration(seconds: 10), (timer) {
      fetchLiveSafetyScore();
    });
  }

  // ─────────────────────────────────────────
  // Fetch Safety Score at current user location
  // ─────────────────────────────────────────
  Future fetchLiveSafetyScore() async {
    if (currentLocation == null) return;

    try {
      final response = await http.post(
        Uri.parse("https://safeher-backend-ywcs.onrender.com/api/current-safety"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "lat": currentLocation!.latitude,
          "lng": currentLocation!.longitude,
          "current_time": DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        setState(() {
          currentSafetyScore = (data["safety_score"] as num).toDouble();
          currentSafetyRating = data["safety_rating"];
          currentSuburb = data["suburb"];
        });
      }
    } catch (e) {
      print("Live safety track error: $e");
    }
  }

  // ─────────────────────────────────────────
  // Get source coordinates from backend
  // ─────────────────────────────────────────
  Future getSourceCoordinates() async {
    if (sourceController.text.isEmpty) {
      sourceLocation = null;
      return;
    }

    if (sourceController.text.trim() == "Current Location") {
      sourceLocation = currentLocation;
      return;
    }

    try {
      final response = await http.post(
        Uri.parse("https://safeher-backend-ywcs.onrender.com/api/destination"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"address": sourceController.text}),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        setState(() {
          sourceLocation = LatLng(data["lat"], data["lng"]);
        });
      } else {
        setState(() {
          sourceLocation = null;
        });
      }
    } catch (e) {
      print("Source geocode error: $e");
      setState(() {
        sourceLocation = null;
      });
    }
  }

  // ─────────────────────────────────────────
  // Get destination coordinates from backend
  // ─────────────────────────────────────────
  Future getDestinationCoordinates() async {
    if (destinationController.text.isEmpty) {
      destination = null;
      return;
    }

    try {
      final response = await http.post(
        Uri.parse("https://safeher-backend-ywcs.onrender.com/api/destination"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"address": destinationController.text}),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        setState(() {
          destination = LatLng(data["lat"], data["lng"]);
        });
      } else {
        setState(() {
          destination = null;
        });
      }
    } catch (e) {
      print("Destination geocode error: $e");
      setState(() {
        destination = null;
      });
    }
  }

  // ─────────────────────────────────────────
  // Get Crime Summary from backend
  // ─────────────────────────────────────────
  Future loadCrimeSummary() async {
    if (sourceLocation == null || destination == null) return;

    setState(() {
      loadingCrime = true;
      crimeSummary = null;
    });

    try {
      final response = await http.post(
        Uri.parse("https://safeher-backend-ywcs.onrender.com/api/crime-summary"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "start_lat": sourceLocation!.latitude,
          "start_lng": sourceLocation!.longitude,
          "end_lat": destination!.latitude,
          "end_lng": destination!.longitude,
          "current_time": DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        setState(() {
          crimeSummary = data;
          loadingCrime = false;
        });
      } else {
        setState(() {
          loadingCrime = false;
        });
      }
    } catch (e) {
      print("Crime summary error: $e");
      setState(() {
        loadingCrime = false;
      });
    }
  }

  // ─────────────────────────────────────────
  // Get Route from backend
  // ─────────────────────────────────────────
  Future loadRoute() async {
    if (currentLocation == null) return;

    setState(() {
      loadingRoute = true;
      routes = [];
      selectedRouteIndex = 0;
    });

    await getSourceCoordinates();
    await getDestinationCoordinates();

    if (sourceLocation == null || destination == null) {
      setState(() {
        loadingRoute = false;
      });
      // Show elegant SnackBar error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "Failed to resolve route coordinates. Please verify addresses.",
            ),
            backgroundColor: Color(0xFFE74C3C),
          ),
        );
      }
      return;
    }

    // Load crime reports in parallel as backup
    loadCrimeSummary();

    try {
      final response = await http.post(
        Uri.parse("https://safeher-backend-ywcs.onrender.com/api/get-route"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "start_lat": sourceLocation!.latitude,
          "start_lng": sourceLocation!.longitude,
          "end_lat": destination!.latitude,
          "end_lng": destination!.longitude,
          "current_time": DateTime.now().toIso8601String(),
        }),
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        setState(() {
          routes = data["routes"] ?? [];
          if (data["crime_summary"] != null) {
            crimeSummary = data["crime_summary"];
          }
          if (routes.isNotEmpty) {
            selectedRouteIndex = 0;
            List coords = routes[0]["route"];
            routePoints = coords.map((c) => LatLng(c[1], c[0])).toList();
          } else {
            routePoints = [];
          }
          loadingRoute = false;
        });
      } else {
        print("Route server returned status: ${response.statusCode}");
        setState(() {
          loadingRoute = false;
        });
      }
    } catch (e) {
      print("Route error: $e");
      setState(() {
        loadingRoute = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.kBg,

      body: SafeArea(
        child: Column(
          children: [
            const PageHeader(title: 'Safe Routes'),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildInputCard(),

                    SizedBox(height: 16),

                    _buildMapPreview(),

                    SizedBox(height: 16),

                    if (routes.isNotEmpty) ...[
                      SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Suggested Routes',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: context.kText,
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      _buildRouteSwitcherList(),
                      SizedBox(height: 18),
                    ],

                    if (isTracking) ...[
                      // "Finish Trip & Give Feedback" button
                      SizedBox(
                        width: double.infinity,
                        child: GestureDetector(
                          onTap: finishTripMonitoring,
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFE74C3C), Color(0xFFC0392B)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xFFE74C3C).withOpacity(0.35),
                                  blurRadius: 14,
                                  offset: Offset(0, 6),
                                )
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.stop_rounded, color: Colors.white),
                                SizedBox(width: 8),
                                Text(
                                  "Finish Trip & Give Feedback",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ] else ...[
                      // "Get Directions" button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: loadingRoute ? null : loadRoute,
                          icon: Icon(Icons.navigation),
                          label: loadingRoute
                              ? Text("Loading route...")
                              : Text("Get Directions"),
                        ),
                      ),
                      if (routes.isNotEmpty) ...[
                        SizedBox(height: 12),
                        // "Start Trip & Monitor" button
                        SizedBox(
                          width: double.infinity,
                          child: GestureDetector(
                            onTap: startTripMonitoring,
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                gradient: kPinkPurpleGradient,
                                borderRadius: BorderRadius.circular(30),
                                boxShadow: [
                                  BoxShadow(
                                    color: kPink.withOpacity(0.35),
                                    blurRadius: 14,
                                    offset: Offset(0, 6),
                                  )
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.play_arrow_rounded, color: Colors.white),
                                  SizedBox(width: 8),
                                  Text(
                                    "Start Trip & Monitor",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],

                    SizedBox(height: 20),

                    _buildCrimeSummaryCard(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  // Premium Safety & Crime Analytics Card
  // ─────────────────────────────────────────
  Widget _buildCrimeSummaryCard() {
    if (loadingCrime) {
      return Container(
        padding: EdgeInsets.all(20),
        decoration: context.kCardDecoration,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  valueColor: AlwaysStoppedAnimation<Color>(kPink),
                ),
              ),
              SizedBox(height: 14),
              Text(
                "Analyzing route crime intelligence...",
                style: TextStyle(
                  color: context.kSubtext,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (crimeSummary == null) {
      return Container(
        padding: EdgeInsets.all(16),
        decoration: context.kCardDecoration,
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: kLightPurple,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shield_outlined,
                color: kPurple,
                size: 20,
              ),
            ),
            SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "SafeHer Safety Intelligence",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: context.kText,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "Enter your destination to fetch real-time route analytics and crime reports.",
                    style: TextStyle(fontSize: 12, color: context.kSubtext),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final summary = crimeSummary!;
    final overallRating = summary["overall_safety_rating"] ?? "High Safety";
    final timePeriod = summary["current_time_period"] ?? "Unknown";
    final tip = summary["safety_tip"] ?? "";
    final startArea = summary["start_area"] ?? {};
    final endArea = summary["end_area"] ?? {};
    final breakdown = summary["crime_breakdown"] as Map<String, dynamic>? ?? {};

    Color ratingColor;
    IconData ratingIcon;

    if (overallRating == "Caution Advised") {
      ratingColor = Color(0xFFE74C3C);
      ratingIcon = Icons.warning_rounded;
    } else if (overallRating == "Moderate Safety") {
      ratingColor = Color(0xFFF39C12);
      ratingIcon = Icons.info_outline_rounded;
    } else {
      ratingColor = Color(0xFF27AE60);
      ratingIcon = Icons.verified_user_rounded;
    }

    return Container(
      padding: EdgeInsets.all(20),
      decoration: context.kCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.analytics_outlined, color: kPurple, size: 22),
              SizedBox(width: 8),
              Text(
                "Crime & Safety Report",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: context.kText,
                ),
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: ratingColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(ratingIcon, color: ratingColor, size: 13),
                    SizedBox(width: 4),
                    Text(
                      overallRating,
                      style: TextStyle(
                        color: ratingColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 6),
          Text(
            "Travel Hour Period: $timePeriod",
            style: TextStyle(
              color: context.kSubtext,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 14),
          const Divider(height: 1, color: Color(0xFFF2EDF8)),
          SizedBox(height: 14),
          // Suburb stats side by side
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "START SUBURB",
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: context.kSubtext,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      startArea["name"] ?? "Start Location",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: context.kText,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "${startArea['distance_km']} km away",
                      style: TextStyle(fontSize: 11, color: context.kSubtext),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Total Crimes: ${startArea['total_crimes']}",
                      style: TextStyle(fontSize: 12, color: context.kText),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "$timePeriod: ${startArea['period_crimes']} cases",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: kPurple,
                      ),
                    ),
                  ],
                ),
              ),
              Container(height: 80, width: 1, color: Color(0xFFF2EDF8)),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "DESTINATION SUBURB",
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: context.kSubtext,
                        letterSpacing: 0.5,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      endArea["name"] ?? "Destination",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: context.kText,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "${endArea['distance_km']} km away",
                      style: TextStyle(fontSize: 11, color: context.kSubtext),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Total Crimes: ${endArea['total_crimes']}",
                      style: TextStyle(fontSize: 12, color: context.kText),
                    ),
                    SizedBox(height: 2),
                    Text(
                      "$timePeriod: ${endArea['period_crimes']} cases",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: kPurple,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          // Crime Categories Pills
          if (breakdown.isNotEmpty) ...[
            Text(
              "TOP ROUTE INCIDENT TYPES",
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: context.kSubtext,
                letterSpacing: 0.5,
              ),
            ),
            SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: breakdown.entries.map((e) {
                return PillTag(
                  "${e.key}: ${e.value}",
                  bg: kLightPink,
                  fg: kPink,
                );
              }).toList(),
            ),
            SizedBox(height: 16),
          ],
          // Tip alert
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: overallRating == "Caution Advised"
                  ? Color(0xFFFFF5F5)
                  : Color(0xFFF6FDF9),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: overallRating == "Caution Advised"
                    ? Color(0xFFFFD8D8)
                    : Color(0xFFE1F7EC),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  overallRating == "Caution Advised"
                      ? Icons.warning_amber_rounded
                      : Icons.lightbulb_outline_rounded,
                  color: overallRating == "Caution Advised"
                      ? Color(0xFFE74C3C)
                      : Color(0xFF27AE60),
                  size: 18,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    tip,
                    style: TextStyle(
                      fontSize: 12,
                      color: overallRating == "Caution Advised"
                          ? Color(0xFFC0392B)
                          : Color(0xFF2E7D32),
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────
  // Destination input card
  // ─────────────────────────────────────────
  // ─────────────────────────────────────────
  // Combined Premium Source & Destination Input Card
  // ─────────────────────────────────────────
  Widget _buildInputCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: context.kCardDecoration,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue,
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: TextField(
                  controller: sourceController,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: context.kText,
                  ),
                  decoration: InputDecoration(
                    hintText: "Enter source address",
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 4),
                  ),
                  onChanged: (val) {
                    setState(() {});
                  },
                ),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
                icon: Icon(
                  Icons.my_location_rounded,
                  color: sourceController.text == "Current Location"
                      ? Colors.blue
                      : context.kSubtext,
                  size: 20,
                ),
                onPressed: () {
                  setState(() {
                    sourceController.text = "Current Location";
                    sourceLocation = currentLocation;
                  });
                },
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
            child: Divider(color: kLightPurple.withOpacity(0.5), thickness: 1),
          ),
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kPink,
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: TextField(
                  controller: destinationController,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: context.kText,
                  ),
                  decoration: InputDecoration(
                    hintText: "Enter destination",
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 4),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────
  // Compile Map Markers Dynamically
  // ─────────────────────────────────────────
  List<Marker> _buildMapMarkers() {
    List<Marker> list = [];

    // 1. Live location tracking marker
    if (currentLocation != null) {
      list.add(
        Marker(
          point: currentLocation!,
          width: 40,
          height: 40,
          child: Icon(Icons.my_location, color: Colors.blue, size: 34),
        ),
      );
    }

    // 2. Start route location marker (green/blue circle if custom start)
    if (sourceLocation != null && sourceLocation != currentLocation) {
      list.add(
        Marker(
          point: sourceLocation!,
          width: 40,
          height: 40,
          child: Icon(
            Icons.trip_origin_rounded,
            color: Colors.blue,
            size: 26,
          ),
        ),
      );
    }

    // 3. Destination location marker
    if (destination != null) {
      list.add(
        Marker(
          point: destination!,
          width: 40,
          height: 40,
          child: Icon(Icons.location_on, color: Colors.red, size: 34),
        ),
      );
    }

    // 4. Police stations along the selected route
    if (routes.isNotEmpty &&
        selectedRouteIndex >= 0 &&
        selectedRouteIndex < routes.length) {
      final route = routes[selectedRouteIndex];
      final List<dynamic> stations = route["police_stations"] ?? [];
      for (var station in stations) {
        final double? lat = (station["lat"] as num?)?.toDouble();
        final double? lng = (station["lng"] as num?)?.toDouble();
        final String name = station["name"] ?? "Police Station";
        if (lat != null && lng != null) {
          list.add(
            Marker(
              point: LatLng(lat, lng),
              width: 34,
              height: 34,
              child: Tooltip(
                message: name,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.indigo, width: 2.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.indigo.withOpacity(0.35),
                        blurRadius: 6,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.local_police_rounded,
                    color: Colors.indigo,
                    size: 18,
                  ),
                ),
              ),
            ),
          );
        }
      }
    }

    return list;
  }

  // ─────────────────────────────────────────
  // Map Preview
  // ─────────────────────────────────────────
  Widget _buildMapPreview() {
    if (currentLocation == null) {
      return Center(child: CircularProgressIndicator());
    }

    return Container(
      height: 320,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),

        child: Stack(
          children: [
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: sourceLocation ?? currentLocation!,
                initialZoom: 14,
              ),

              children: [
                TileLayer(
                  urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                  userAgentPackageName: 'com.example.safeher',
                ),

                MarkerLayer(markers: _buildMapMarkers()),

                PolylineLayer(polylines: _buildPolylines()),
              ],
            ),

            // Glowing Live Safety Widget Floating on the Top-Right of Map
            Positioned(top: 12, right: 12, child: _buildLiveSafetyBadge()),

            // Zoom Controls
            Positioned(
              right: 16,
              bottom: 16,
              child: Column(
                children: [
                  FloatingActionButton(
                    heroTag: "routesZoomIn",
                    mini: true,
                    backgroundColor: Colors.white,
                    elevation: 4,
                    child: Icon(Icons.add, color: kPurple),
                    onPressed: _zoomIn,
                  ),
                  SizedBox(height: 8),
                  FloatingActionButton(
                    heroTag: "routesZoomOut",
                    mini: true,
                    backgroundColor: Colors.white,
                    elevation: 4,
                    child: Icon(Icons.remove, color: kPurple),
                    onPressed: _zoomOut,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────
  // Glowing Live Safety Score Badge
  // ─────────────────────────────────────────
  Widget _buildLiveSafetyBadge() {
    if (currentLocation == null) return SizedBox.shrink();

    final score = currentSafetyScore ?? 85.0;
    final suburb = currentSuburb ?? "Determining Suburb...";

    Color ratingColor;
    if (score >= 80.0) {
      ratingColor = Color(0xFF27AE60);
    } else if (score >= 60.0) {
      ratingColor = Color(0xFFF39C12);
    } else {
      ratingColor = Color(0xFFE74C3C);
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.92),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ratingColor.withOpacity(0.35), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: ratingColor.withOpacity(0.25),
            blurRadius: 12,
            spreadRadius: 1,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildPulseDot(ratingColor),
              SizedBox(width: 6),
              Text(
                "LIVE SCORE",
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  color: Colors.grey[800],
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Text(
            "${score.round()}%",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: ratingColor,
              height: 1.0,
            ),
          ),
          SizedBox(height: 2),
          Text(
            suburb,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: context.kText,
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────
  // Tween-animated Pulsing live green/orange/red dot
  // ─────────────────────────────────────────
  Widget _buildPulseDot(Color color) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0.35, end: 1.0),
      duration: Duration(milliseconds: 1100),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.7),
                  blurRadius: 4,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ─────────────────────────────────────────
  // Route color coordinator (Blue for Safest, distinct colors for alternates)
  // ─────────────────────────────────────────
  Color _getRouteColor(int index, bool isSelected, bool isSafest) {
    if (isSafest) {
      return isSelected ? Colors.blue : Colors.blue.withOpacity(0.35);
    }

    Color baseColor;
    switch (index) {
      case 1:
        baseColor = Color(0xFFF39C12); // Radiant Coral-Orange
        break;
      case 2:
        baseColor = Color(0xFF27AE60); // Emerald Green
        break;
      case 3:
        baseColor = Color(0xFF8E44AD); // Deep Purple
        break;
      default:
        baseColor = Color(0xFFE91E63); // Radiant Pink/Rose
    }

    return isSelected ? baseColor : baseColor.withOpacity(0.35);
  }

  // ─────────────────────────────────────────
  // Build Route Polyline Layers
  // ─────────────────────────────────────────
  List<Polyline> _buildPolylines() {
    List<Polyline> list = [];
    if (routes.isEmpty) {
      if (routePoints.isNotEmpty) {
        list.add(Polyline(points: routePoints, strokeWidth: 5.0, color: kPink));
      }
      return list;
    }

    // Render unselected routes first, so selected route is drawn on top
    for (int i = routes.length - 1; i >= 0; i--) {
      if (i == selectedRouteIndex) continue;

      final route = routes[i];
      List coords = route["route"] ?? [];
      List<LatLng> points = coords.map((c) => LatLng(c[1], c[0])).toList();
      final isSafest = i == 0;

      list.add(
        Polyline(
          points: points,
          strokeWidth: 4.5,
          color: _getRouteColor(i, false, isSafest),
        ),
      );
    }

    // Render active selected route on top
    if (selectedRouteIndex >= 0 && selectedRouteIndex < routes.length) {
      final route = routes[selectedRouteIndex];
      List coords = route["route"] ?? [];
      List<LatLng> points = coords.map((c) => LatLng(c[1], c[0])).toList();
      final isSafest = selectedRouteIndex == 0;

      list.add(
        Polyline(
          points: points,
          strokeWidth: 6.5,
          color: _getRouteColor(selectedRouteIndex, true, isSafest),
        ),
      );
    }

    return list;
  }

  // ─────────────────────────────────────────
  // Build Interactive Suggested Routes List
  // ─────────────────────────────────────────
  Widget _buildRouteSwitcherList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: routes.length,
      separatorBuilder: (context, index) => SizedBox(height: 12),
      itemBuilder: (context, index) {
        final route = routes[index];
        final isSelected = index == selectedRouteIndex;
        final isSafest = index == 0;

        final double safetyScore = (route["safety_score"] as num).toDouble();
        final double distanceMeters = (route["distance"] as num).toDouble();
        final double durationSeconds = (route["duration"] as num).toDouble();

        final String durationStr = "${(durationSeconds / 60).round()} min";
        final String distanceStr =
            "${(distanceMeters / 1000).toStringAsFixed(1)} km";

        final int policeStations = route["police_stations_count"] ?? 0;
        final int crimes = route["period_crimes"] ?? 0;

        Color scoreColor;
        if (safetyScore >= 80.0) {
          scoreColor = Color(0xFF27AE60);
        } else if (safetyScore >= 60.0) {
          scoreColor = Color(0xFFF39C12);
        } else {
          scoreColor = Color(0xFFE74C3C);
        }

        Color routeColor = _getRouteColor(index, true, isSafest);

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedRouteIndex = index;
              List coords = route["route"];
              routePoints = coords.map((c) => LatLng(c[1], c[0])).toList();
            });
          },
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isSelected
                        ? routeColor
                        : Colors.grey.withOpacity(0.15),
                    width: isSelected ? 2.0 : 1.0,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isSelected
                          ? routeColor.withOpacity(0.15)
                          : Colors.black.withOpacity(0.04),
                      blurRadius: 12,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.route_rounded, color: routeColor, size: 22),
                        SizedBox(width: 10),
                        Text(
                          isSafest ? "Safest Route" : "Alternate Route $index",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                            color: context.kText,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          "${safetyScore.round()}% Safety",
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                            color: scoreColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          size: 15,
                          color: context.kSubtext,
                        ),
                        SizedBox(width: 5),
                        Text(durationStr, style: context.kCaption),
                        SizedBox(width: 14),
                        Icon(
                          Icons.map_outlined,
                          size: 15,
                          color: context.kSubtext,
                        ),
                        SizedBox(width: 5),
                        Text(distanceStr, style: context.kCaption),
                      ],
                    ),
                    SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        PillTag(
                          "$policeStations Police Stations",
                          bg: Colors.blue.withOpacity(0.08),
                          fg: Colors.blue[700],
                        ),
                        PillTag(
                          "$crimes crimes recently",
                          bg: crimes > 20
                              ? Color(0xFFFFF0F0)
                              : Color(0xFFEBFDF3),
                          fg: crimes > 20
                              ? Color(0xFFC0392B)
                              : Color(0xFF27AE60),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              if (isSafest)
                Positioned(
                  top: -1,
                  right: 20,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [routeColor, routeColor.withOpacity(0.8)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.shield_rounded,
                          color: Colors.white,
                          size: 14,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'RECOMMENDED',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 10,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
