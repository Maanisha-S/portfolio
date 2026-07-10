import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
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
              _buildSocialCircle(context, FontAwesomeIcons.github, AppStrings.githubUrl),
              const SizedBox(width: 20),
              _buildSocialCircle(context, Icons.email, "mailto:${AppStrings.email}"),
              const SizedBox(width: 20),
              _buildSocialCircle(context, FontAwesomeIcons.linkedinIn, AppStrings.linkedIn),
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

  Widget _buildSocialCircle(BuildContext context, IconData icon, String url) {
    bool isEmail = url.startsWith('mailto:');
    
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            final uri = Uri.parse(url);
            try {
              final launched = await launchUrl(
                uri,
                mode: isEmail 
                    ? (kIsWeb ? LaunchMode.platformDefault : LaunchMode.externalApplication) 
                    : LaunchMode.platformDefault,
              );
              
              if (!launched && isEmail) {
                await Clipboard.setData(const ClipboardData(text: AppStrings.email));
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Email copied to clipboard!")),
                  );
                }
              }
            } catch (e) {
              if (isEmail) {
                await Clipboard.setData(const ClipboardData(text: AppStrings.email));
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Email copied to clipboard!")),
                  );
                }
              }
            }
          },
          borderRadius: BorderRadius.circular(30),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.accentPurple.withOpacity(0.3)),
            ),
            child: Icon(icon, color: AppColors.accentPurple, size: 20),
          ),
        ),
      ),
    );
  }
}
