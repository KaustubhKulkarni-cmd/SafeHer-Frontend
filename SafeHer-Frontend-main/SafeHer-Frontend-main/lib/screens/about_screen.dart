import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
              _buildHeader(context),
              SizedBox(height: 10),
              Center(
                child: Hero(
                  tag: 'app_logo',
                  child: Image.asset('assets/logo.png', width: 120, height: 120),
                ),
              ),
              SizedBox(height: 20),
              _buildSectionTitle(context, 'About SafeHer AI'),
              _buildSectionText(
                  context,
                  "SafeHer AI is a next-generation women's safety platform. "
                  "Our mission is to empower women to navigate the world with confidence and peace of mind by leveraging artificial intelligence, real-time location tracking, and community-driven safety metrics."),
              SizedBox(height: 30),
              _buildSectionTitle(context, 'Core Functionalities'),
              SizedBox(height: 16),
              _buildFeatureRow(context, Icons.chat_bubble_rounded, kPurple, 'AI Assistant', 'A proactive smart companion that monitors your journey, offers safety tips, and helps plan well-lit routes.'),
              SizedBox(height: 16),
              _buildFeatureRow(context, Icons.local_police_rounded, kPink, 'SOS Emergency', 'Instantly alert your trusted guardians and local authorities with your live location with a single tap.'),
              SizedBox(height: 16),
              _buildFeatureRow(context, Icons.route_rounded, kPurple, 'Safe Routes', 'Dynamic maps that highlight safe zones and suggest alternate routes based on real-time lighting and safety data.'),
              SizedBox(height: 16),
              _buildFeatureRow(context, Icons.people_alt_rounded, kPink, 'Trusted Guardians', 'A tight-knit circle of family and friends who can track your journey and receive automated updates.'),
              SizedBox(height: 40),
              Center(
                child: Text(
                  'Version 1.0.0',
                  style: TextStyle(color: context.kSubtext, fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 20, bottom: 10),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: context.kCard,
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
              ),
              child: Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: context.kText),
            ),
          ),
          SizedBox(width: 16),
          Text('About', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: context.kText)),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: context.kText, letterSpacing: -0.5),
    );
  }

  Widget _buildSectionText(BuildContext context, String text) {
    return Padding(
      padding: EdgeInsets.only(top: 12),
      child: Text(
        text,
        style: TextStyle(fontSize: 15, color: context.kSubtext, height: 1.5),
      ),
    );
  }

  Widget _buildFeatureRow(BuildContext context, IconData icon, Color color, String title, String description) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.kCard,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: Offset(0, 4))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: context.kText)),
                SizedBox(height: 4),
                Text(description, style: TextStyle(fontSize: 13, color: context.kSubtext, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
