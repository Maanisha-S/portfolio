import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../providers/theme_bloc.dart';
import '../core/constants.dart';
import '../widgets/glass_container.dart';

class FloatingNavBar extends StatelessWidget {
  final List<String> items;
  final Function(int) onItemTap;
  final int activeIndex;

  const FloatingNavBar({
    super.key,
    required this.items,
    required this.onItemTap,
    required this.activeIndex,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        final isDark = state.themeMode == ThemeMode.dark;

        final isMobile = MediaQuery.of(context).size.width < 700;

        return GlassContainer(
          radius: 30,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse},
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                ...items.asMap().entries.map((entry) {
                  final index = entry.key;
                  final label = entry.value;
                  final isActive = activeIndex == index;

                  return GestureDetector(
                    onTap: () => onItemTap(index),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 12 : 15, 
                        vertical: isMobile ? 6 : 8
                      ),
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.accentPurple : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        label,
                        style: TextStyle(
                          color: isActive ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                          fontSize: isMobile ? 14 : 16,
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(width: 10),
                IconButton(
                  icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode, size: 20),
                  onPressed: () {
                    context.read<ThemeBloc>().add(ToggleThemeEvent());
                  },
                ),
              ],
            ),
          ),
          ),
        );
      },
    );
  }
}
