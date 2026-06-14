import 'package:flutter/material.dart';
import 'service_card.dart';

class ServicesGrid extends StatelessWidget {
  const ServicesGrid({super.key});

  // Dummy data list - isko aap provider ya constants file me bhi rakh sakte hain
  final List<Map<String, dynamic>> services = const [
    {'title': 'Plumbing', 'iconPath': 'assets/icons/plumbing.png', 'color': Color(0xFFF3F7FF), 'route': '/plumber'},
    {'title': 'Electrical', 'iconPath': 'assets/icons/electrical.png', 'color': Color(0xFFFFF8EC), 'route': '/electrician'},
    {'title': 'Cleaning', 'iconPath': 'assets/icons/cleaning.png', 'color': Color(0xFFF3F7FF), 'route': '/cleaner'},
    {'title': 'Carpentry', 'iconPath': 'assets/icons/carpentry.png', 'color': Color(0xFFFFF8EC), 'route': '/carpenter'},
    {'title': 'AC Repair', 'iconPath': 'assets/icons/ac.png', 'color': Color(0xFFF6F8F9), 'route': '/ac_repair'},
    {'title': 'Painting', 'iconPath': 'assets/icons/painting.png', 'color': Color(0xFFFFF0F3), 'route': '/painter'},
    {'title': 'Appliance\nRepair', 'iconPath': 'assets/icons/appliance.png', 'color': Color(0xFFF3F7FF), 'route': '/appliance'},
    {'title': 'More', 'iconPath': 'assets/icons/more.png', 'color': Color(0xFFF6F8F9), 'route': '/all_services'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Popular Services',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              TextButton(
                onPressed: () {
                  // Navigate to full list
                },
                child: const Text(
                  'View All',
                  style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Grid View
          GridView.builder(
            shrinkWrap: true, // Important: Kyunki ye SingleChildScrollView ke andar hai
            physics: const NeverScrollableScrollPhysics(),
            itemCount: services.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, // 1 row me 4 items image ke hisab se
              childAspectRatio: 0.8, // Icon aur text ko adjust karne ke liye
              crossAxisSpacing: 10,
              mainAxisSpacing: 16,
            ),
            itemBuilder: (context, index) {
              final service = services[index];
              return ServiceCard(
                title: service['title'],
                iconPath: service['iconPath'],
                bgColor: service['color'],
                onTap: () {
                  // Yahan NavigationService ya GoRouter/AutoRoute use karein
                  // navigator.pushNamed(service['route']);
                  print('Navigating to ${service['route']}');
                },
              );
            },
          ),
        ],
      ),
    );
  }
}