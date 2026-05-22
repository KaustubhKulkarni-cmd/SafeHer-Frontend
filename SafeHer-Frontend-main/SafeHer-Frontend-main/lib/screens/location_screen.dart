import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  List<dynamic> _historyList = [];
  bool _isLoading = true;
  String? _errorMessage;

  // Stats
  int _totalTrips = 0;
  double _avgSafetyScore = 0.0;

  @override
  void initState() {
    super.initState();
    fetchHistory();
  }

  Future<void> fetchHistory() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await http.get(
        Uri.parse("http://127.0.0.1:5000/api/monitoring/history/gZjd2nm5MKPF20xJll9srBfoVao1"),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List<dynamic>;
        setState(() {
          _historyList = data;
          _totalTrips = data.length;
          if (data.isNotEmpty) {
            double totalScore = 0;
            int count = 0;
            for (var trip in data) {
              final routeDetails = trip["route_details"];
              if (routeDetails != null && routeDetails["safety_score"] != null) {
                totalScore += (routeDetails["safety_score"] as num).toDouble();
                count++;
              }
            }
            _avgSafetyScore = count > 0 ? (totalScore / count) : 0.0;
          } else {
            _avgSafetyScore = 0.0;
          }
          _isLoading = false;
        });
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
      print("History fetch error: $e");
    }
  }

  String formatTimestamp(String isoString) {
    try {
      final dt = DateTime.parse(isoString).toLocal();
      final months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      final day = dt.day;
      final month = months[dt.month - 1];
      final year = dt.year;
      final hour = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
      final min = dt.minute.toString().padLeft(2, '0');
      final ampm = dt.hour >= 12 ? 'PM' : 'AM';
      return '$month $day, $year • $hour:$min $ampm';
    } catch (e) {
      return isoString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: Column(
          children: [
            PageHeader(
              title: 'Trip History',
              actions: [
                IconButton(
                  icon: const Icon(Icons.refresh_rounded, color: kPurple),
                  onPressed: fetchHistory,
                ),
              ],
            ),
            Expanded(
              child: RefreshIndicator(
                color: kPink,
                onRefresh: fetchHistory,
                child: _buildBody(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(kPink),
        ),
      );
    }

    if (_errorMessage != null) {
      return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.7,
          alignment: CenterKey.alignment,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline_rounded, color: Color(0xFFE74C3C), size: 48),
              const SizedBox(height: 16),
              Text(
                _errorMessage!,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16, color: kText),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                "Make sure the backend is running and pull to retry.",
                style: TextStyle(color: kSubtext, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: fetchHistory,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text("Retry"),
              ),
            ],
          ),
        ),
      );
    }

    if (_historyList.isEmpty) {
      return SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.7,
          alignment: CenterKey.alignment,
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color(0xFFF6F0FC),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.history_toggle_off_rounded,
                  color: kPurple,
                  size: 56,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                "No Trip History Yet",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kText),
              ),
              const SizedBox(height: 8),
              const Text(
                "Once you start and finish a safe route trip, your history and learning suggestions will be saved here.",
                style: TextStyle(color: kSubtext, fontSize: 13, height: 1.4),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildStatsRow(),
          const SizedBox(height: 24),
          const Text(
            "Visited Routes Log",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: kText),
          ),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _historyList.length,
            separatorBuilder: (context, index) => const SizedBox(height: 14),
            itemBuilder: (context, index) {
              final trip = _historyList[index];
              return _buildTripCard(trip);
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: kCardDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "TOTAL TRIPS",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: kSubtext,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "$_totalTrips",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: kPurple,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: kCardDecoration,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "AVG SAFETY",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: kSubtext,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "${_avgSafetyScore.round()}%",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    color: kPink,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTripCard(Map<String, dynamic> trip) {
    final routeDetails = trip["route_details"] ?? {};
    final feedback = trip["feedback"] ?? {};
    final timestamp = trip["timestamp"] ?? "";
    final rating = feedback["rating"] ?? 5;
    final comment = feedback["text"] ?? "";
    final suggestion = feedback["suggestion"] ?? "";

    final routeName = routeDetails["name"] ?? "Route";
    final safetyScore = (routeDetails["safety_score"] as num?)?.toDouble() ?? 100.0;
    final startSub = routeDetails["start_suburb"] ?? "Start";
    final endSub = routeDetails["end_suburb"] ?? "Destination";
    
    final double distMeters = (routeDetails["distance"] as num?)?.toDouble() ?? 0.0;
    final double durSecs = (routeDetails["duration"] as num?)?.toDouble() ?? 0.0;
    final String distStr = "${(distMeters / 1000).toStringAsFixed(1)} km";
    final String durStr = "${(durSecs / 60).round()} min";

    Color scoreColor;
    if (safetyScore >= 80.0) {
      scoreColor = const Color(0xFF27AE60);
    } else if (safetyScore >= 60.0) {
      scoreColor = const Color(0xFFF39C12);
    } else {
      scoreColor = const Color(0xFFE74C3C);
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: kCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Date + Safety Score Badge
          Row(
            children: [
              Expanded(
                child: Text(
                  formatTimestamp(timestamp),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: kSubtext,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: scoreColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "${safetyScore.round()}% Safe",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: scoreColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          
          // Suburbs flow (Start to Destination)
          Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 1.5,
                    height: 16,
                    color: Colors.grey[300],
                  ),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: kPink,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      startSub,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: kText,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      endSub,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: kText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Route metadata (Time & Distance)
          Row(
            children: [
              Text(
                "$routeName • $durStr • $distStr",
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: kSubtext,
                ),
              ),
              const Spacer(),
              Row(
                children: List.generate(5, (index) {
                  return Icon(
                    index < rating ? Icons.star_rounded : Icons.star_border_rounded,
                    color: Colors.amber,
                    size: 16,
                  );
                }),
              ),
            ],
          ),
          
          // User feedback comment if available
          if (comment.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              "\"$comment\"",
              style: const TextStyle(
                fontSize: 13,
                fontStyle: FontStyle.italic,
                color: kText,
              ),
            ),
          ],
          
          // AI Learning Suggestion Card
          if (suggestion.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF9F6FD),
                border: Border.all(color: kPurple.withOpacity(0.12)),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.lightbulb_outline_rounded,
                    color: kPurple,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "SAFEHER LEARNING AGENT SUGGESTION",
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: kPurple,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          suggestion,
                          style: const TextStyle(
                            fontSize: 12,
                            color: kText,
                            height: 1.4,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class CenterKey {
  static const alignment = Alignment.center;
}
