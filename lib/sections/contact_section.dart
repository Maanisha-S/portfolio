import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants.dart';
import '../widgets/glass_container.dart';
import '../widgets/custom_button.dart';
import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();


  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  Future<void> sendEmail() async {
    final response = await http.post(
      Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
      headers: {
        'origin': 'https://maanisha-portfolio-af925.web.app',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'service_id': 'service_x2pwvse',
        'template_id': 'template_6l8v5qh',
        'user_id': 'NibBB-rpfuNBzoACn',
        'template_params': {
          'from_name': nameController.text,
          'from_email': emailController.text,
          'message': messageController.text,
        }
      }),
    );
    
    if (!mounted) return;

    if (response.statusCode == 200) {
      nameController.clear();
      emailController.clear();
      messageController.clear();
      _formKey.currentState!.reset();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Message sent successfully ✅")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to send message ❌")),
      );
    }
  }


  Future<void> openPhone() async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: AppStrings.phone,
    );

    try {
      final launched = await launchUrl(phoneUri);
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Could not open dialer")),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Error: Dialer not found")),
        );
      }
    }
  }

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
          _buildHeader("Get In Touch"),
          const SizedBox(height: 60),
          LayoutBuilder(
            builder: (context, constraints) {
              if (isMobile) {
                return Column(
                  children: [
                    _buildContactInfo(),
                    const SizedBox(height: 40),
                    _buildContactForm(),
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 2, child: _buildContactInfo()),
                  const SizedBox(width: 60),
                  Expanded(flex: 3, child: _buildContactForm()),
                ],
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

  Widget _buildContactInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Let's work together!",
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ).animate().fadeIn(),
        const SizedBox(height: 20),
        const Text(
          "I'm always open to discussing new projects, creative ideas or opportunities.",
          style: TextStyle(fontSize: 16, height: 1.6, color: Colors.grey),
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 40),
        _buildInfoTile(Icons.email, "Email", AppStrings.email, onTap: () async {
          final Uri emailUri = Uri(
            scheme: 'mailto',
            path: AppStrings.email,
          );
          try {
            final launched = await launchUrl(emailUri,
                mode: kIsWeb ? LaunchMode.platformDefault : LaunchMode.externalApplication);
            if (!launched) {
              await Clipboard.setData(
                  const ClipboardData(text: AppStrings.email));
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Email copied to clipboard!")),
                );
              }
            }
          } catch (e) {
            await Clipboard.setData(
                const ClipboardData(text: AppStrings.email));
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Email copied to clipboard!")),
              );
            }
          }
        }),
        const SizedBox(height: 20),
        _buildInfoTile(Icons.phone, "Phone", AppStrings.phone, onTap: openPhone),
        const SizedBox(height: 20),
        _buildInfoTile(Icons.location_on, "Location", AppStrings.location),
      ],
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value,
      {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.accentPurple.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.accentPurple, size: 24),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(color: Colors.grey, fontSize: 14)),
                Text(value,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactForm() {
    return Container(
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
        padding: const EdgeInsets.all(40),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
            _buildTextField("Your Name", controller: nameController),
            const SizedBox(height: 20),
            _buildTextField("Your Email", controller: emailController),
            const SizedBox(height: 20),
            _buildTextField("Message",
                maxLines: 5, controller: messageController),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: "Send Message",
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    await sendEmail();
                  }
                },
              ),
            ),
            ],
        ),
      ),
      ),
    ).animate().fadeIn(delay: 600.ms).slideX(begin: 0.1);
  }

  Widget _buildTextField(String label,
      {int maxLines = 1, required TextEditingController controller}) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Please enter $label";
        }
        return null;
      },
      style: TextStyle(color: isDark ? Colors.white : Colors.black87),
      decoration: InputDecoration(
        labelText: label,
        labelStyle:
        TextStyle(color: isDark ? Colors.white70 : Colors.black54),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(
              color: isDark
                  ? Colors.white.withOpacity(0.1)
                  : Colors.black12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:
          const BorderSide(color: AppColors.accentPurple),
        ),
        filled: true,
        fillColor: isDark
            ? Colors.white.withOpacity(0.05)
            : Colors.black.withOpacity(0.02),
      ),
    );
  }
}