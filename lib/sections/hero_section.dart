import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants.dart';
import '../widgets/custom_button.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewProjects;
  final VoidCallback onDownloadResume;

  const HeroSection({
    super.key,
    required this.onViewProjects,
    required this.onDownloadResume,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isMobile = size.width < 700;

    return Container(
      height: size.height,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primaryDeepViolet,
            AppColors.accentPurple.withOpacity(0.8),
            Theme.of(context).scaffoldBackgroundColor,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Background animated circles
          Positioned(
            top: -100,
            right: -50,
            child: _buildAnimatedCircle(350, AppColors.accentPink.withOpacity(0.35)),
          ),
          Positioned(
            bottom: 50,
            left: -150,
            child: _buildAnimatedCircle(450, AppColors.accentPurple.withOpacity(0.3)),
          ),
          Positioned(
            top: 200,
            left: 100,
            child: _buildAnimatedCircle(200, const Color(0xFF00C9FF).withOpacity(0.2)), // Cyan glow
          ),
          // Frosted glass backdrop
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 80.0, sigmaY: 80.0),
              child: Container(
                color: Colors.black.withOpacity(0.1),
              ),
            ),
          ),
          
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Hello, I'm",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: isMobile ? 18 : 24,
                    letterSpacing: 2,
                  ),
                ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2),
                
                const SizedBox(height: 10),
                
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Colors.white, AppColors.accentPink, AppColors.accentPurple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(bounds),
                  child: Text(
                    AppStrings.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 48 : 84,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1.5,
                      height: 1.1,
                    ),
                  ).animate().fadeIn(delay: 200.ms, duration: 800.ms).scale(begin: const Offset(0.9, 0.9)),
                ),
                
                const SizedBox(height: 15),
                
                Text(
                  AppStrings.role,
                  style: TextStyle(
                    color: AppColors.primarySoftLavender,
                    fontSize: isMobile ? 20 : 32,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 2.0,
                  ),
                ).animate()
                 .fadeIn(delay: 400.ms).slideY(begin: 0.2)
                 .shimmer(delay: 1.seconds, duration: 3.seconds, color: Colors.white.withOpacity(0.4), curve: Curves.easeInOut),
                
                const SizedBox(height: 25),
                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    AppStrings.tagline,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: isMobile ? 14 : 18,
                    ),
                  ),
                ).animate().fadeIn(delay: 600.ms),
                
                const SizedBox(height: 40),
                
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 20,
                  runSpacing: 20,
                  children: [
                    CustomButton(
                      text: "View Projects",
                      onPressed: onViewProjects,
                    ),
                    CustomButton(
                      text: "Resume",
                      isPrimary: false,
                      icon: Icons.download,
                      onPressed: onDownloadResume,
                    ),
                  ],
                ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.5),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedCircle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    ).animate(onPlay: (controller) => controller.repeat(reverse: true))
     .scale(begin: const Offset(1, 1), end: const Offset(1.2, 1.2), duration: 3.seconds)
     .move(begin: const Offset(0, 0), end: const Offset(20, 20), duration: 3.seconds);
  }
}
