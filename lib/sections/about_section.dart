import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants.dart';
import '../widgets/glass_container.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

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
          _buildHeader("About Me"),
          const SizedBox(height: 40),
          if (isMobile)
            _buildMobileLayout()
          else
            _buildDesktopLayout(size),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(Size size) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: AppColors.primaryGradient,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accentPurple.withOpacity(0.3),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                height: 300, // Fixed height instead of intrinsic to rule out engine bugs
                child: const Center(
                  child: Icon(Icons.person, size: 120, color: Colors.white),
                ),
              ).animate().fadeIn().scale(delay: 200.ms),
            ),
            const SizedBox(width: 60),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.experience,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.accentPurple,
                    ),
                  ).animate().fadeIn().slideX(begin: 0.1),
                  const SizedBox(height: 20),
                  const Text(
                    AppStrings.aboutIntro,
                    style: TextStyle(fontSize: 18, height: 1.6, fontWeight: FontWeight.w400),
                  ).animate().fadeIn(delay: 300.ms),
                  const SizedBox(height: 30),
                  Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    children: AppStrings.expertise.map((skill) => _buildExpertiseCard(skill)).toList(),
                  ).animate().fadeIn(delay: 500.ms),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 60),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _buildDetailCard(
                  "My Journey",
                  AppStrings.myJourney,
                  Icons.alt_route_rounded,
                ),
              ),
              const SizedBox(width: 30),
              Expanded(
                child: _buildDetailCard(
                  "My Philosophy",
                  AppStrings.workPhilosophy,
                  Icons.psychology_outlined,
                ),
              ),
              const SizedBox(width: 30),
              Expanded(
                child: _buildDetailCard(
                  "Beyond Coding",
                  AppStrings.beyondCoding,
                  Icons.rocket_launch_outlined,
                ),
              ),
            ],
          ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.1),
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        Container(
          height: 200,
          width: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            gradient: AppColors.primaryGradient,
          ),
          child: const Center(
            child: Icon(Icons.person, size: 80, color: Colors.white),
          ),
        ).animate().fadeIn().scale(),
        const SizedBox(height: 30),
        Text(
          AppStrings.experience,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.accentPurple,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          AppStrings.aboutIntro,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, height: 1.6),
        ),
        const SizedBox(height: 30),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 10,
          children: AppStrings.expertise.map((skill) => _buildExpertiseCard(skill)).toList(),
        ),
        const SizedBox(height: 40),
        _buildDetailCard("My Journey", AppStrings.myJourney, Icons.alt_route_rounded),
        const SizedBox(height: 20),
        _buildDetailCard("My Philosophy", AppStrings.workPhilosophy, Icons.psychology_outlined),
        const SizedBox(height: 20),
        _buildDetailCard("Beyond Coding", AppStrings.beyondCoding, Icons.rocket_launch_outlined),
      ],
    );
  }

  Widget _buildDetailCard(String title, String content, IconData icon) {
    return GlassContainer(
      padding: const EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.accentPurple, size: 28),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            content,
            style: const TextStyle(fontSize: 15, height: 1.6, color: Colors.blueGrey),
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

  Widget _buildExpertiseCard(String title) {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, size: 18, color: AppColors.accentPurple),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
