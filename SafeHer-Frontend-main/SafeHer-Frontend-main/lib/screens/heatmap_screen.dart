import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class HeatmapScreen extends StatefulWidget {
  const HeatmapScreen({super.key});

  @override
  State<HeatmapScreen> createState() => _HeatmapScreenState();
}

class _HeatmapScreenState extends State<HeatmapScreen> {
  bool _isLoading = true;
  String? _errorMessage;
  List<dynamic> _heatPoints = [];
  
  // Center roughly on Pune
  final LatLng _puneCenter = LatLng(18.5204, 73.8567);
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    fetchHeatmapData();
  }

  Future<void> fetchHeatmapData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse("https://safeher-backend-ywcs.onrender.com/api/heatmap/crimes"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["success"] == true) {
          setState(() {
            _heatPoints = data["data"] ?? [];
            _isLoading = false;
          });
        } else {
          setState(() {
            _errorMessage = "Failed to load heatmap data.";
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _errorMessage = "Server returned code: ${response.statusCode}";
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = "Network or server connection failed";
        _isLoading = false;
      });
      print("Heatmap fetch error: $e");
    }
  }

  Color _getHeatColor(double weight) {
    if (weight > 0.8) return Colors.red;
    if (weight > 0.5) return Colors.orange;
    if (weight > 0.2) return Colors.amber;
    return Colors.yellow;
  }

  double _getHeatRadius(double weight) {
    // base radius + dynamic radius based on relative crime volume
    return 15.0 + (weight * 30.0);
  }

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
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.kBg,
      body: SafeArea(
        child: Column(
          children: [
            PageHeader(
              title: 'Crime Heatmap',
              actions: [
                IconButton(
                  icon: Icon(Icons.refresh_rounded, color: kPurple),
                  onPressed: fetchHeatmapData,
                ),
              ],
            ),
            Expanded(
              child: _buildMapArea(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapArea() {
    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(kPink),
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline_rounded, color: Colors.red, size: 48),
            SizedBox(height: 16),
            Text(_errorMessage!, style: TextStyle(color: context.kText)),
            SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: kPurple, foregroundColor: Colors.white),
              onPressed: fetchHeatmapData,
              child: Text("Retry"),
            )
          ],
        ),
      );
    }

    // Create layered circles for a more realistic "heatmap" blur effect
    List<CircleMarker> layeredCircles = [];
    
    for (var hp in _heatPoints) {
      final lat = (hp["lat"] as num).toDouble();
      final lng = (hp["lng"] as num).toDouble();
      final weight = (hp["weight"] as num).toDouble();
      
      final baseColor = _getHeatColor(weight);
      final maxRadius = _getHeatRadius(weight);
      final point = LatLng(lat, lng);

      // Outer glow (large, very transparent)
      layeredCircles.add(CircleMarker(
        point: point,
        color: baseColor.withOpacity(0.2),
        useRadiusInMeter: false,
        radius: maxRadius * 1.5,
        borderStrokeWidth: 0,
      ));
      
      // Mid glow (medium, slightly transparent)
      layeredCircles.add(CircleMarker(
        point: point,
        color: baseColor.withOpacity(0.4),
        useRadiusInMeter: false,
        radius: maxRadius * 1.0,
        borderStrokeWidth: 0,
      ));

      // Core (small, opaque)
      layeredCircles.add(CircleMarker(
        point: point,
        color: baseColor.withOpacity(0.7),
        useRadiusInMeter: false,
        radius: maxRadius * 0.5,
        borderStrokeWidth: 0,
      ));
    }

    return Stack(
      children: [
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: _puneCenter,
            initialZoom: 11.5,
          ),
          children: [
            TileLayer(
              urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
              userAgentPackageName: 'com.example.safeher',
            ),
            CircleLayer(circles: layeredCircles),
            MarkerLayer(
              markers: _heatPoints.map((hp) {
                final lat = (hp["lat"] as num).toDouble();
                final lng = (hp["lng"] as num).toDouble();
                final count = hp["count"];
                final station = hp["station"];
                return Marker(
                  point: LatLng(lat, lng),
                  width: 130,
                  height: 50,
                  child: Tooltip(
                    message: "${station}: ${count} crimes",
                    child: Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.85),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.black12, width: 1),
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              station.toString(),
                              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 9, color: Colors.black54),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              "${count} Crimes",
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.black87),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
        
        // Zoom Controls
        Positioned(
          right: 16,
          bottom: 16,
          child: Column(
            children: [
              FloatingActionButton(
                heroTag: "zoomInBtn",
                mini: true,
                backgroundColor: Colors.white,
                elevation: 4,
                child: Icon(Icons.add, color: kPurple),
                onPressed: _zoomIn,
              ),
              SizedBox(height: 8),
              FloatingActionButton(
                heroTag: "zoomOutBtn",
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
    );
  }
}
