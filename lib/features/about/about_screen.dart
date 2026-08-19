import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/section_widgets.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Tixolve')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 60),
        children: [
          Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: AppColors.heroGradientLight,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.flag_circle_outlined, color: Colors.white, size: 32),
                const SizedBox(height: 12),
                Text('Our Story', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white)),
                const SizedBox(height: 10),
                Text(
                  'Founded in Addis Ababa, Tixolve began with a simple belief: Ethiopian talent can build world-class software. '
                  'Today we partner with startups and enterprises to design and ship products that compete globally.',
                  style: TextStyle(color: Colors.white.withOpacity(0.9), height: 1.5),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(child: _pillar(context, 'Mission', 'Turning ideas into digital solutions that create real impact.')),
                const SizedBox(width: 12),
                Expanded(child: _pillar(context, 'Vision', 'To be Africa\'s most trusted software partner.')),
              ],
            ),
          ),
          const SectionHeader(title: 'Core Values'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: const [
                _ValueChip('Integrity'),
                _ValueChip('Craftsmanship'),
                _ValueChip('Collaboration'),
                _ValueChip('Innovation'),
                _ValueChip('Reliability'),
              ],
            ),
          ),
          const SectionHeader(title: 'Company Timeline'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: const [
                _TimelineTile(year: '2021', text: 'Tixolve founded in Addis Ababa'),
                _TimelineTile(year: '2022', text: 'Shipped first 20 client apps'),
                _TimelineTile(year: '2024', text: 'Expanded into ERP & enterprise systems'),
                _TimelineTile(year: '2026', text: 'Serving clients across 3 continents', isLast: true),
              ],
            ),
          ),
          const SectionHeader(title: 'Meet the Team'),
          SizedBox(
            height: 160,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: 4,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (context, i) => SizedBox(
                width: 110,
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: AppColors.primaryBlue.withOpacity(0.12),
                      child: const Icon(Icons.person, color: AppColors.primaryBlue, size: 36),
                    ),
                    const SizedBox(height: 10),
                    Text('Team Member', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Office'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SoftCard(
              child: Row(
                children: [
                  const Icon(Icons.location_on_outlined, color: AppColors.primaryBlue),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text('Bole Road, Addis Ababa, Ethiopia', style: Theme.of(context).textTheme.bodyMedium),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pillar(BuildContext context, String title, String text) => SoftCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.primaryBlue)),
            const SizedBox(height: 8),
            Text(text, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      );
}

class _ValueChip extends StatelessWidget {
  const _ValueChip(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: AppColors.primaryBlue.withOpacity(0.08),
      labelStyle: const TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.w600),
      side: BorderSide.none,
    );
  }
}

class _TimelineTile extends StatelessWidget {
  const _TimelineTile({required this.year, required this.text, this.isLast = false});
  final String year;
  final String text;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: const BoxDecoration(color: AppColors.primaryBlue, shape: BoxShape.circle),
              ),
              if (!isLast) Expanded(child: Container(width: 2, color: AppColors.lightGray)),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(year, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.primaryBlue)),
                  const SizedBox(height: 4),
                  Text(text, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
