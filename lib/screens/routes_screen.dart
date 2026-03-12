// import 'package:flutter/material.dart';
// import '../theme/app_theme.dart';
// import '../widgets/common_widgets.dart';

// class RoutesScreen extends StatelessWidget {
//   const RoutesScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: kBg,
//       body: SafeArea(
//         child: Column(children: [
//           const PageHeader(title: 'Safe Routes'),
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//                 _buildInputCard(),
//                 const SizedBox(height: 16),
//                 _buildRoutePreview(),
//                 const SizedBox(height: 20),
//                 const Text('Suggested Routes', style: kTitle),
//                 const SizedBox(height: 12),
//                 _SafestRouteCard(
//                   name: 'Via Main Street',
//                   time: '12 min',
//                   distance: '1.2 km',
//                   safetyPct: 92,
//                   tags: const ['Well-lit', 'CCTV'],
//                 ),
//                 const SizedBox(height: 12),
//                 _RouteCard(
//                   name: 'Via Park Avenue',
//                   time: '15 min',
//                   distance: '1.5 km',
//                   safetyPct: 78,
//                   tags: const ['Busy Street', 'Lit'],
//                 ),
//                 const SizedBox(height: 12),
//                 _RouteCard(
//                   name: 'Via Back Road',
//                   time: '10 min',
//                   distance: '0.9 km',
//                   safetyPct: 55,
//                   tags: const ['Shortcut'],
//                 ),
//                 const SizedBox(height: 20),
//               ]),
//             ),
//           ),
//         ]),
//       ),
//     );
//   }

//   Widget _buildInputCard() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: kCardDecoration,
//       child: Column(children: [
//         _RouteInputRow(dotColor: kPink, hint: 'Current Location'),
//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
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
//         const Center(
//           child: Column(mainAxisSize: MainAxisSize.min, children: [
//             Icon(Icons.near_me_rounded, color: kPurple, size: 32),
//             SizedBox(height: 8),
//             Text('Route preview',
//                 style: TextStyle(color: kSubtext, fontSize: 14, fontWeight: FontWeight.w500)),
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
//       const SizedBox(width: 14),
//       Expanded(
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//           decoration: BoxDecoration(
//             color: kBg,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Text(hint, style: kCaption),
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
//         padding: const EdgeInsets.all(18),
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
//           padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
//           decoration: const BoxDecoration(
//             gradient: kPinkPurpleGradient,
//             borderRadius: BorderRadius.only(
//               bottomLeft: Radius.circular(12),
//               bottomRight: Radius.circular(12),
//             ),
//           ),
//           child: const Row(mainAxisSize: MainAxisSize.min, children: [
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
//       padding: const EdgeInsets.all(18),
//       decoration: kCardDecoration,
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
//     if (safetyPct >= 80) return const Color(0xFF27AE60);
//     if (safetyPct >= 60) return const Color(0xFFF39C12);
//     return const Color(0xFFE74C3C);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//       Row(children: [
//         const Icon(Icons.route_rounded, color: kText, size: 22),
//         const SizedBox(width: 10),
//         Text(name,
//             style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: kText)),
//         const Spacer(),
//         Text('$safetyPct%',
//             style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: _safetyColor)),
//       ]),
//       const SizedBox(height: 8),
//       Row(children: [
//         const Icon(Icons.access_time_rounded, size: 15, color: kSubtext),
//         const SizedBox(width: 5),
//         Text(time, style: kCaption),
//         const SizedBox(width: 14),
//         Text(distance, style: kCaption),
//       ]),
//       const SizedBox(height: 10),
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
//         Uri.parse("http://127.0.0.1:5000/get-route"),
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
//       backgroundColor: kBg,
//       body: SafeArea(
//         child: Column(children: [

//           const PageHeader(title: 'Safe Routes'),

//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [

//                   _buildInputCard(),

//                   const SizedBox(height: 16),

//                   _buildRoutePreview(),

//                   const SizedBox(height: 20),

//                   const Text('Suggested Routes', style: kTitle),

//                   const SizedBox(height: 12),

//                   const _SafestRouteCard(
//                     name: 'Safest Route',
//                     time: '12 min',
//                     distance: '1.2 km',
//                     safetyPct: 92,
//                     tags: ['Well-lit', 'CCTV'],
//                   ),

//                   const SizedBox(height: 12),

//                   const _RouteCard(
//                     name: 'Alternate Route',
//                     time: '15 min',
//                     distance: '1.5 km',
//                     safetyPct: 78,
//                     tags: ['Busy Street', 'Lit'],
//                   ),

//                   const SizedBox(height: 12),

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
//       padding: const EdgeInsets.all(16),
//       decoration: kCardDecoration,
//       child: Column(children: [

//         _RouteInputRow(dotColor: kPink, hint: 'Current Location'),

//         Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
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
//                   child: const Icon(Icons.my_location, color: Colors.blue),
//                 ),

//                 Marker(
//                   point: endLocation,
//                   width: 40,
//                   height: 40,
//                   child: const Icon(Icons.location_on, color: Colors.red),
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
//         const SizedBox(width: 14),
//         Expanded(
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//             decoration: BoxDecoration(
//               color: kBg,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Text(hint, style: kCaption),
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
//       padding: const EdgeInsets.all(18),
//       decoration: kCardDecoration,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               const Icon(Icons.route_rounded, color: kText),
//               const SizedBox(width: 10),
//               Text(name, style: kTitle),
//               const Spacer(),
//               Text("$safetyPct%"),
//             ],
//           ),
//           const SizedBox(height: 6),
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
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//             decoration: const BoxDecoration(
//               color: Colors.pink,
//               borderRadius: BorderRadius.all(Radius.circular(10)),
//             ),
//             child: const Text(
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
//         Uri.parse("http://127.0.0.1:5000/api/get-route"),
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
//       backgroundColor: kBg,

//       body: SafeArea(
//         child: Column(
//           children: [

//             const PageHeader(title: 'Safe Routes'),

//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   children: [

//                     _buildRoutePreview(),

//                     const SizedBox(height: 16),

//                     ElevatedButton.icon(
//                       onPressed: loadRoute,
//                       icon: const Icon(Icons.navigation),
//                       label: const Text("Get Directions"),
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
//       return const Center(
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
//                   child: const Icon(
//                     Icons.my_location,
//                     color: Colors.blue,
//                     size: 35,
//                   ),
//                 ),

//                 Marker(
//                   point: destination,
//                   width: 40,
//                   height: 40,
//                   child: const Icon(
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

import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class RoutesScreen extends StatefulWidget {
  const RoutesScreen({super.key});

  @override
  State<RoutesScreen> createState() => _RoutesScreenState();
}

class _RoutesScreenState extends State<RoutesScreen> {

  LatLng? currentLocation;
  LatLng? destination;

  final TextEditingController destinationController =
      TextEditingController();

  List<LatLng> routePoints = [];

  bool loadingRoute = false;

  @override
  void initState() {
    super.initState();
    getCurrentLocation();
  }

  // ─────────────────────────────────────────
  // Get Live Location
  // ─────────────────────────────────────────
  Future getCurrentLocation() async {

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) return;

    LocationPermission permission =
        await Geolocator.requestPermission();

    Position position =
        await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high);

    setState(() {
      currentLocation =
          LatLng(position.latitude, position.longitude);
    });
  }

  // ─────────────────────────────────────────
  // Get destination coordinates from backend
  // ─────────────────────────────────────────
  Future getDestinationCoordinates() async {

    if (destinationController.text.isEmpty) return;

    final response = await http.post(
      Uri.parse("http://127.0.0.1:5000/api/destination"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "address": destinationController.text
      }),
    );

    var data = jsonDecode(response.body);

    setState(() {
      destination = LatLng(data["lat"], data["lng"]);
    });
  }

  // ─────────────────────────────────────────
  // Get Route from backend
  // ─────────────────────────────────────────
  Future loadRoute() async {

    if (currentLocation == null) return;

    setState(() {
      loadingRoute = true;
    });

    await getDestinationCoordinates();

    if (destination == null) return;

    try {

      final response = await http.post(
        Uri.parse("http://127.0.0.1:5000/api/get-route"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "start_lat": currentLocation!.latitude,
          "start_lng": currentLocation!.longitude,
          "end_lat": destination!.latitude,
          "end_lng": destination!.longitude
        }),
      );

      var data = jsonDecode(response.body);

      List coords = data["route"];

      setState(() {
        routePoints =
            coords.map((c) => LatLng(c[1], c[0])).toList();
        loadingRoute = false;
      });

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
      backgroundColor: kBg,

      body: SafeArea(
        child: Column(
          children: [

            const PageHeader(title: 'Safe Routes'),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [

                    _buildDestinationCard(),

                    const SizedBox(height: 16),

                    _buildMapPreview(),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: loadingRoute ? null : loadRoute,
                        icon: const Icon(Icons.navigation),
                        label: loadingRoute
                            ? const Text("Loading route...")
                            : const Text("Get Directions"),
                      ),
                    ),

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
  // Destination input card
  // ─────────────────────────────────────────
  Widget _buildDestinationCard() {

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: kCardDecoration,
      child: Row(
        children: [

          const Icon(Icons.location_on, color: kPink),

          const SizedBox(width: 12),

          Expanded(
            child: TextField(
              controller: destinationController,
              decoration: const InputDecoration(
                hintText: "Enter destination",
                border: InputBorder.none,
              ),
            ),
          ),

        ],
      ),
    );
  }

  // ─────────────────────────────────────────
  // Map Preview
  // ─────────────────────────────────────────
  Widget _buildMapPreview() {

    if (currentLocation == null) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return Container(
      height: 320,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),

        child: FlutterMap(

          options: MapOptions(
            initialCenter: currentLocation!,
            initialZoom: 15,
          ),

          children: [

            TileLayer(
              urlTemplate:
                  "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            ),

            MarkerLayer(
              markers: [

                Marker(
                  point: currentLocation!,
                  width: 40,
                  height: 40,
                  child: const Icon(
                    Icons.my_location,
                    color: Colors.blue,
                    size: 34,
                  ),
                ),

                if (destination != null)
                  Marker(
                    point: destination!,
                    width: 40,
                    height: 40,
                    child: const Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 34,
                    ),
                  ),

              ],
            ),

            PolylineLayer(
              polylines: [

                Polyline(
                  points: routePoints,
                  strokeWidth: 5,
                  color: Colors.pink,
                )

              ],
            ),

          ],
        ),
      ),
    );
  }
}

