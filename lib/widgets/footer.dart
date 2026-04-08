import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/constants.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark 
            ? AppColors.bgDark.withOpacity(0.9) 
            : Colors.white.withOpacity(0.9),
        border: Border(top: BorderSide(color: Theme.of(context).dividerColor.withOpacity(0.1))),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialCircle(FontAwesomeIcons.github, AppStrings.githubUrl),
              const SizedBox(width: 20),
              _buildSocialCircle(Icons.email, "mailto:${AppStrings.email}"),
              const SizedBox(width: 20),
              _buildSocialCircle(FontAwesomeIcons.linkedinIn, AppStrings.linkedIn),
            ],
          ),
          const SizedBox(height: 40),
          Text(
            "Designed & Built by ${AppStrings.name}",
            style: TextStyle(
              color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6),
              fontSize: 16,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget _buildSocialCircle(IconData icon, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () async {
          final uri = Uri.parse(url);
          if (await canLaunchUrl(uri)) {
            await launchUrl(
              uri,
              mode: url.startsWith('mailto:') || url.startsWith('tel:')
                  ? LaunchMode.externalApplication 
                  : LaunchMode.platformDefault,
            );
          }
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.accentPurple.withOpacity(0.3)),
          ),
          child: Icon(icon, color: AppColors.accentPurple, size: 20),
        ),
      ),
    );
  }
}
