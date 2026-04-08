import 'package:flutter/material.dart';
import 'package:portfolio/core/constants.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/project_model.dart';
import '../widgets/glass_container.dart';
import '../widgets/custom_button.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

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
          _buildHeader("Featured Projects"),
          const SizedBox(height: 60),
          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 30,
                runSpacing: 30,
                alignment: WrapAlignment.center,
                children: projects.map((project) {
                  return SizedBox(
                    width: isMobile ? constraints.maxWidth : (constraints.maxWidth - 60) / 3,
                    child: _buildProjectCard(context, project),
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

  Widget _buildProjectCard(BuildContext context, Project project) {
    return ProjectCard(project: project);
  }
}

class ProjectCard extends StatefulWidget {
  final Project project;
  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: isHovered ? (Matrix4.identity()..translate(0, -10, 0)) : Matrix4.identity(),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          boxShadow: Theme.of(context).brightness == Brightness.light 
              ? [
                  BoxShadow(
                    color: Colors.grey[500]!,
                    offset: isHovered ? const Offset(15, 15) : const Offset(10, 10),
                    blurRadius: isHovered ? 25 : 20,
                    spreadRadius: 1,
                  ),
                  BoxShadow(
                    color: Colors.white,
                    offset: isHovered ? const Offset(-15, -15) : const Offset(-10, -10),
                    blurRadius: isHovered ? 25 : 20,
                    spreadRadius: 1,
                  ),
                ]
              : [],
        ),
        child: GlassContainer(
          radius: 25,
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image Placeholder with Gradient
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primaryDeepViolet.withOpacity(0.8),
                      AppColors.accentPurple.withOpacity(0.6),
                    ],
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.mobile_friendly,
                    size: 60,
                    color: Colors.white.withOpacity(0.5),
                  ),
                ),
              ),
              
              Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.project.name,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.project.description,
                      style: TextStyle(
                        color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: widget.project.techUsed.map((tech) => _buildTechChip(tech)).toList(),
                    ),
                    const SizedBox(height: 30),
                    CustomButton(
                      text: "View Live",
                      icon: Icons.launch,
                      onPressed: () async {
                        if (widget.project.playStoreLink != null) {
                          final url = Uri.parse(widget.project.playStoreLink!);
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url);
                          }
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTechChip(String tech) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.accentPurple.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.accentPurple.withOpacity(0.3)),
      ),
      child: Text(
        tech,
        style: const TextStyle(
          fontSize: 12, 
          color: AppColors.accentPurple,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
