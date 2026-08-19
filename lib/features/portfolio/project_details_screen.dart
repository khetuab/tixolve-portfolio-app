import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/models.dart';
import '../../shared/widgets/gradient_button.dart';

class ProjectDetailsScreen extends StatefulWidget {
  const ProjectDetailsScreen({super.key, required this.project});

  final ProjectItem project;

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> {
  bool _favorited = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            leading: const BackButton(color: Colors.white),
            actions: [
              IconButton(
                icon: Icon(_favorited ? Icons.favorite : Icons.favorite_border, color: Colors.white),
                onPressed: () => setState(() => _favorited = !_favorited),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(color: p.color),
                child: Center(
                  //child: Icon(Icons.apps_rounded, size: 96, color: Colors.white.withOpacity(0.35)),
                  child: Image.network(
                      p.appicon,
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: p.color.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(p.category, style: TextStyle(color: p.color, fontWeight: FontWeight.w700, fontSize: 12)),
                  ),
                  const SizedBox(height: 14),
                  Text(p.title, style: Theme.of(context).textTheme.displayMedium),
                  const SizedBox(height: 14),
                  Text(p.description, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.midGray)),
                  const SizedBox(height: 22),
                  Text('Technologies Used', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: p.technologies
                        .map((t) => Chip(label: Text(t), backgroundColor: Theme.of(context).cardTheme.color))
                        .toList(),
                  ),
                  const SizedBox(height: 22),
              Text(
                'Screenshots',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),

              SizedBox(
                height: 240,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: p.screenshots.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        p.screenshots[index],
                        width: 120,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;

                          return Container(
                            width: 120,
                            alignment: Alignment.center,
                            child: const CircularProgressIndicator(),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 120,
                            decoration: BoxDecoration(
                              color: p.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(Icons.broken_image),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
                  const SizedBox(height: 28),
                  GradientButton(
                    label: 'Start a Similar Project',
                    icon: Icons.arrow_forward,
                    expand: true,
                    onPressed: () => context.push('/request-project'),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
