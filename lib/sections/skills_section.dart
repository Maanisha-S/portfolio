import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bool isMobile = size.width < 700;

    final List<Map<String, dynamic>> skills = [
      {"name": "Flutter", "level": 0.95, "icon": const FlutterLogo(size: 48)},
      {"name": "Dart", "level": 0.9, "icon": Icons.code},
      {"name": "Firebase", "level": 0.85, "icon": Icons.cloud},
      {"name": "REST APIs", "level": 0.9, "icon": Icons.api},
      {"name": "BLoC", "level": 0.8, "icon": Icons.architecture},
      {"name": "n8n Automation", "level": 0.75, "icon": Icons.auto_fix_high},
    ];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : size.width * 0.1,
        vertical: 80,
      ),
      child: Column(
        children: [
          _buildHeader("Technical Skills"),
          const SizedBox(height: 60),
          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 30,
                runSpacing: 30,
                alignment: WrapAlignment.center,
                children: skills.asMap().entries.map((entry) {
                  final index = entry.key;
                  final skill = entry.value;
                  return SizedBox(
                    width: isMobile ? constraints.maxWidth : (constraints.maxWidth - 60) / 3,
                    child: SkillCardWidget(skill: skill, index: index),
                  );
                }).toList(),
              );
            },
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

}

class SkillCardWidget extends StatefulWidget {
  final Map<String, dynamic> skill;
  final int index;

  const SkillCardWidget({super.key, required this.skill, required this.index});

  @override
  State<SkillCardWidget> createState() => _SkillCardWidgetState();
}

class _SkillCardWidgetState extends State<SkillCardWidget> with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
       vsync: this,
       duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutBack),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        if (!mounted) return;
        setState(() => _isHovered = true);
        _animController.forward();
      },
      onExit: (_) {
        if (!mounted) return;
        setState(() => _isHovered = false);
        _animController.reverse();
      },
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) => Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          decoration: BoxDecoration(
            color: _isHovered 
                ? AppColors.accentPurple.withOpacity(0.15) 
                : (Theme.of(context).brightness == Brightness.dark ? AppColors.bgDark.withOpacity(0.5) : Colors.white.withOpacity(0.5)),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: _isHovered 
                  ? AppColors.accentPink.withOpacity(0.8) 
                  : (Theme.of(context).brightness == Brightness.dark ? Colors.grey.withOpacity(0.4) : Colors.black.withOpacity(0.05)),
              width: _isHovered ? 2 : 1,
            ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: AppColors.accentPink.withOpacity(0.4),
                      blurRadius: 30,
                      spreadRadius: 5,
                      offset: const Offset(0, 10),
                    )
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    )
                  ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isHovered ? AppColors.accentPink.withOpacity(0.2) : Colors.white.withOpacity(0.05),
                  boxShadow: _isHovered ? [
                    BoxShadow(
                      color: AppColors.accentPink.withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 2,
                    )
                  ] : [],
                ),
                child: widget.skill['icon'] is IconData 
                  ? Icon(widget.skill['icon'], 
                      color: _isHovered ? Colors.white : AppColors.accentPurple, 
                      size: 48,
                    )
                  : ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        _isHovered ? Colors.white : AppColors.accentPurple, 
                        BlendMode.srcIn,
                      ),
                      child: widget.skill['icon'] as Widget,
                    ),
              ),
              const SizedBox(height: 25),
              Text(
                widget.skill['name'],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20, 
                  fontWeight: FontWeight.bold,
                  color: _isHovered ? Colors.white : (Theme.of(context).brightness == Brightness.dark ? Colors.white.withOpacity(0.8) : Colors.black87),
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
      ).animate().fadeIn(delay: (100 * widget.index).ms, duration: 600.ms).slideY(begin: 0.1, curve: Curves.easeOutBack),
    );
  }
}
