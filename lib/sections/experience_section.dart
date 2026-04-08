import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants.dart';
import '../widgets/glass_container.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isMobile = size.width < 700;

    final List<Map<String, String>> experiences = [
      {
        "company": "10decoders Pvt Ltd",
        "role": "Flutter Developer",
        "period": "May 2025 – Present",
        "desc": "Developed enterprise applications with REST API, QR-based systems, and real-time alerts."
      },
      {
        "company": "Grasp Software Solution",
        "role": "Flutter Developer",
        "period": "2024 – 2025",
        "desc": "Built scalable e-learning applications with video streaming and progress tracking."
      },
      {
        "company": "Vinsup Infotech",
        "role": "Flutter Developer",
        "period": "2023 – 2024",
        "desc": "Developed delivery partner apps with real-time tracking and order management."
      },
    ];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : size.width * 0.1,
        vertical: 80,
      ),
      child: Column(
        children: [
          _buildHeader("Work Experience"),
          const SizedBox(height: 60),
          Column(
            children: experiences.asMap().entries.map((entry) {
              return _buildTimelineItem(
                context,
                entry.value['company']!,
                entry.value['role']!,
                entry.value['period']!,
                entry.value['desc']!,
                isLast: entry.key == experiences.length - 1,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(String title) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Container(
          width: 60,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.accentPurple,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }

  Widget _buildTimelineItem(
    BuildContext context,
    String company,
    String role,
    String period,
    String desc, {
    required bool isLast,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(
                  color: AppColors.accentPurple,
                  shape: BoxShape.circle,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: AppColors.accentPurple.withOpacity(0.3),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 30),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: Theme.of(context).brightness == Brightness.light 
                      ? [
                          BoxShadow(
                            color: Colors.grey[500]!,
                            offset: const Offset(10, 10),
                            blurRadius: 20,
                            spreadRadius: 1,
                          ),
                          const BoxShadow(
                            color: Colors.white,
                            offset: Offset(-10, -10),
                            blurRadius: 20,
                            spreadRadius: 1,
                          ),
                        ]
                      : [],
                ),
                child: GlassContainer(
                  padding: const EdgeInsets.all(30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              company,
                              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.accentPurple),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            period,
                            style: TextStyle(color: Colors.grey[600], fontSize: 14),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        role,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        desc,
                        style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn().slideX(begin: 0.1),
            ),
          ),
        ],
      ),
    );
  }
}
