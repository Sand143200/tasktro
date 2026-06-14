import 'package:flutter/material.dart';

class ServiceCard extends StatelessWidget {
  final String title;
  final String iconPath;
  final Color bgColor;
  final VoidCallback onTap;

  const ServiceCard({
    super.key,
    required this.title,
    required this.iconPath,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          // Icon Box
          Container(
            height: 64,
            width: 64,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16), // Rounded corners like the image
            ),
            child: Center(
              // Pura app complete hone ke baad inko actual images se replace karein
              // Image.asset(iconPath, height: 32, width: 32),
              child: Icon(Icons.build, color: Colors.grey[700]), // Placeholder icon
            ),
          ),
          const SizedBox(height: 8),
          // Title Text
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
              height: 1.2, // Appliance \n Repair ke liye line height
            ),
          ),
        ],
      ),
    );
  }
}