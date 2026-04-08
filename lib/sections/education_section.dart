import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants.dart';
import '../widgets/glass_container.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isMobile = size.width < 700;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : size.width * 0.1,
        vertical: 80,
      ),
      child: Column(
        children: [
          _buildHeader("Education"),
          const SizedBox(height: 60),
          _buildEducationCard(
            "Bachelor of Science in Computer Science",
            "Sri Parasakthi College for Women, Courtallam",
            "2020 - 2023",
            context
          ),
          const SizedBox(height: 30),
          _buildEducationCard(
            "Higher Secondary School",
            "Tmt. Manjammal Girls Higher Secondary School, Tenkasi",
            "2019 - 2020",
            context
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

  Widget _buildEducationCard(String degree, String college, String year, BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: isDark 
            ? [] 
            : [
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
              ],
      ),
      child: GlassContainer(
      padding: const EdgeInsets.all(30),
      width: double.infinity,
      child: Row(
        children: [
          const Icon(Icons.school, size: 40, color: AppColors.accentPurple),
          const SizedBox(width: 30),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  degree,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  college,
                  style: const TextStyle(
                    fontSize: 18, 
                    color: AppColors.accentPurple,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  year,
                  style: TextStyle(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.grey[400] 
                        : Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn().scale(delay: 200.ms));
  }
}
