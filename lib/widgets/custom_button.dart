import 'package:flutter/material.dart';
import '../core/constants.dart';

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;
  final IconData? icon;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
    this.icon,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryGradient = LinearGradient(
      colors: [AppColors.accentPurple, AppColors.accentPink],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
    final isMobile = MediaQuery.of(context).size.width < 700;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => _animController.forward(),
        onTapUp: (_) {
          _animController.reverse();
          widget.onPressed();
        },
        onTapCancel: () => _animController.reverse(),
        child: AnimatedScale(
          scale: _isHovered ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutBack,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 20 : 32, 
                vertical: isMobile ? 12 : 16
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: widget.isPrimary ? primaryGradient : null,
                color: widget.isPrimary ? null : (isDark ? Colors.white.withOpacity(0.1) : AppColors.bgDark),
                border: widget.isPrimary ? null : Border.all(color: isDark ? Colors.white.withOpacity(0.3) : AppColors.bgDark, width: 1.5),
                boxShadow: _isHovered && widget.isPrimary
                    ? [
                        BoxShadow(
                          color: AppColors.accentPink.withOpacity(0.6),
                          blurRadius: 20,
                          spreadRadius: 2,
                          offset: const Offset(0, 8),
                        )
                      ]
                    : [],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.icon != null) ...[
                    Icon(
                      widget.icon,
                      size: isMobile ? 18 : 20,
                      color: widget.isPrimary ? Colors.white : (isDark ? Colors.white : Colors.white),
                    ),
                    SizedBox(width: isMobile ? 6 : 10),
                  ],
                  Flexible(
                    child: Text(
                      widget.text,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: widget.isPrimary ? Colors.white : (isDark ? Colors.white : Colors.white),
                        fontWeight: FontWeight.bold,
                        fontSize: isMobile ? 14 : 16,
                        letterSpacing: isMobile ? 1.0 : 1.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
