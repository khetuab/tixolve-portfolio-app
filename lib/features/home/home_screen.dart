import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/models/models.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/section_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            title: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    gradient: isDark ? AppColors.heroGradientDark : AppColors.heroGradientLight,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: ClipOval(
                    child: Center(
                      child: Image.asset(
                        'assets/images/tixolve.png',
                        width: 48,
                        height: 48,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(AppStrings.appName, style: Theme.of(context).textTheme.titleLarge),
                // Image.asset(
                //   'assets/images/tixolves1.png',
                //   height: 32,
                //   fit: BoxFit.contain,
                // ),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.share_outlined),
                onPressed: () => Share.share('Check out Tixolve — Turning Ideas Into Digital Solutions.'),
              ),
              IconButton(
                icon: const Icon(Icons.settings_outlined),
                onPressed: () => context.push('/settings'),
              ),
            ],
          ),
          SliverToBoxAdapter(child: _HeroSection()),
          SliverToBoxAdapter(child: _StatsSection()),
          SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Featured Projects',
              subtitle: 'A glimpse of what we\'ve shipped',
              action: TextButton(
                onPressed: () => context.go('/portfolio'),
                child: const Text('View all'),
              ),
            ),
          ),
          SliverToBoxAdapter(child: _FeaturedProjectsCarousel()),
          SliverToBoxAdapter(
            child: SectionHeader(title: 'Technologies We Use', subtitle: 'Modern, battle-tested tools'),
          ),
          SliverToBoxAdapter(child: _TechStrip()),
          SliverToBoxAdapter(
            child: SectionHeader(title: 'Client Testimonials', subtitle: 'What our partners say'),
          ),
          SliverToBoxAdapter(child: _TestimonialsCarousel()),
          SliverToBoxAdapter(child: _WhyChooseSection()),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
      decoration: BoxDecoration(
        gradient: isDark ? AppColors.heroGradientDark : AppColors.heroGradientLight,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: AppColors.accentGold.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.location_on, size: 14, color: AppColors.accentGold),
                    SizedBox(width: 4),
                    Text('Ethiopia · Building for the world',
                        style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text(
                AppStrings.tagline,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(color: Colors.white, height: 1.15),
              ),
              const SizedBox(height: 12),
              Text(
                'Tixolve is an Ethiopian technology company crafting premium mobile apps, backend systems, and digital products for businesses.',
                style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 24),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isSmall = constraints.maxWidth < 380;

                  if (isSmall) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        GradientButton(
                          label: 'Request a Project',
                          icon: Icons.arrow_forward,
                          expand: true,
                          onPressed: () => context.push('/request-project'),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white54),
                            padding: const EdgeInsets.symmetric(vertical: 17),
                          ),
                          onPressed: () => context.go('/services'),
                          child: const Text('Explore Services'),
                        ),
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(
                        child: GradientButton(
                          label: 'Request a Project',
                          icon: Icons.arrow_forward,
                          expand: true,
                          onPressed: () => context.push('/request-project'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white54),
                            padding: const EdgeInsets.symmetric(vertical: 17),
                          ),
                          onPressed: () => context.go('/services'),
                          child: const Text('Explore Services'),
                        ),
                      ),
                    ],
                  );
                },
              )
            ],
          ),
        ],
      ),
    );
  }
}

class _StatsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.deepBlue,
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Row(
        children: [
          Expanded(child: StatItem(value: '14+', label: 'Projects ')),
          Expanded(child: StatItem(value: '25+', label: 'Technologies')),
          Expanded(child: StatItem(value: '2+', label: 'Years\nExperience')),
        ],
      ),
    );
  }
}

class _FeaturedProjectsCarousel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final projects = SampleData.projects.take(4).toList();
    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: projects.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, i) {
          final p = projects[i];
          return GestureDetector(
            onTap: () => context.push('/project-details', extra: p),
            child: Container(
              width: 260,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: p.color,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(p.category, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                  const Spacer(),
                  Text(p.title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text(
                    p.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 12.5, height: 1.4),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: const [
                      Text('View details', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                      SizedBox(width: 6),
                      Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TechStrip extends StatelessWidget {
  static const _tech = [
    'Flutter', 'Firebase', 'Node.js',  'Python', 'MongoDB',
    'Git', 'Figma', 'REST API', 'Supabase',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: _tech
            .map((t) => Chip(
                  label: Text(t),
                  backgroundColor: Theme.of(context).cardTheme.color,
                  side: BorderSide(color: Theme.of(context).dividerColor),
                ))
            .toList(),
      ),
    );
  }
}

class _TestimonialsCarousel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 168,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: SampleData.testimonials.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, i) {
          final t = SampleData.testimonials[i];
          return SizedBox(
            width: 280,
            child: SoftCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: List.generate(5, (i) => Icon(
                          i < t.rating ? Icons.star_rounded : Icons.star_border_rounded,
                          size: 16,
                          color: AppColors.accentGold,
                        )),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: Text(
                      '"${t.feedback}"',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(t.name, style: Theme.of(context).textTheme.titleMedium),
                  Text(t.company, style: TextStyle(color: AppColors.midGray, fontSize: 12)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WhyChooseSection extends StatelessWidget {
  static const _points = [
    ['Professional Development', Icons.engineering_outlined],
    ['Clean, Scalable Code', Icons.code],
    ['Fast Delivery', Icons.speed_outlined],
    ['Affordable Pricing', Icons.payments_outlined],
    ['Long-Term Support', Icons.maps_ugc_outlined],
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Why Choose Tixolve', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 14),
          ..._points.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SoftCard(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      Icon(p[1] as IconData, color: AppColors.primaryBlue),
                      const SizedBox(width: 14),
                      Text(p[0] as String, style: Theme.of(context).textTheme.titleMedium),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
