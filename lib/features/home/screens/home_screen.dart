import 'package:flutter/material.dart';
import '../widgets/home_header.dart';
import '../widgets/hero_banner_slider.dart';
import '../widgets/services_grid.dart';
import '../widgets/how_it_works_section.dart';
import '../widgets/recommended_experts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // App background color
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              HomeHeader(),           // Location, Logo, Notification
              SizedBox(height: 16),
              HeroBannerSlider(),     // "Get Things Done" Banner
              SizedBox(height: 24),
              ServicesGrid(),         // <-- Ye aapka separate category grid hai
              SizedBox(height: 24),
              HowItWorksSection(),    // Steps section
              SizedBox(height: 24),
              RecommendedExperts(),   // Horizontal experts list
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}