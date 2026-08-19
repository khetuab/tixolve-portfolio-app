import 'package:flutter/material.dart';

class ServiceItem {
  const ServiceItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

class ProjectItem {
  const ProjectItem({
    required this.title,
    required this.category,
    required this.description,
    required this.technologies,
    required this.screenshots,
    required this.appicon,
    this.color = const Color(0xFF1657D0),
  });

  final String title;
  final String category;
  final String description;
  final List<String> technologies;
  final List<String> screenshots;
  final Color color;
  final String appicon;
}

class TestimonialItem {
  const TestimonialItem({
    required this.name,
    required this.company,
    required this.feedback,
    required this.rating,
  });

  final String name;
  final String company;
  final String feedback;
  final int rating;
}

class FaqItem {
  const FaqItem({required this.question, required this.answer});
  final String question;
  final String answer;
}

/// Sample data used to make the showroom feel populated.
/// Replace with real API / CMS data when Tixolve's backend is ready.
class SampleData {
  SampleData._();

  static const services = <ServiceItem>[
    ServiceItem(icon: Icons.flutter_dash, title: 'Flutter Development', description: 'Beautiful, native-quality apps for iOS & Android from one codebase.'),
    ServiceItem(icon: Icons.android, title: 'Android Apps', description: 'Robust native and cross-platform Android applications.'),
    ServiceItem(icon: Icons.phone_iphone, title: 'iOS Apps', description: 'Polished, App Store-ready iOS Applications.'),
    ServiceItem(icon: Icons.dns_outlined, title: 'Backend Development', description: 'Scalable APIs, databases, and cloud infrastructure.'),
    ServiceItem(icon: Icons.design_services_outlined, title: 'UI/UX Design', description: 'Research-driven design systems that convert.'),
    ServiceItem(icon: Icons.account_tree_outlined, title: 'ERP Systems', description: 'Tailored enterprise resource planning solutions.'),
    ServiceItem(icon: Icons.auto_fix_high_outlined, title: 'Business Automation', description: 'Automate workflows and cut operational costs.'),
    ServiceItem(icon: Icons.api_outlined, title: 'API Development', description: 'Secure, well-documented REST & GraphQL APIs.'),
    ServiceItem(icon: Icons.build_circle_outlined, title: 'Maintenance', description: 'Ongoing support to keep your product fast and secure.'),
    ServiceItem(icon: Icons.lightbulb_outline, title: 'Consulting', description: 'Technical strategy for startups.'),
  ];

  static const projects = <ProjectItem>[
    ProjectItem(
      title: 'Menahariya Smart',
      category: 'Transportation',
      description:
      'Full-stack bus station automation system for managing routes, bookings, schedules, and passenger services.',
      technologies: ['Flutter', 'Node.js', 'Express', 'MongoDB', 'Get'],
      appicon:
      'https://raw.githubusercontent.com/khetuab/asset_app/main/icons/menehariya.png',
      screenshots: [
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/menehariya/menehariya1.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/menehariya/menehariya2.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/menehariya/menehariya3.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/menehariya/menehariya4.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/menehariya/menehariya5.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/menehariya/menehariya6.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/menehariya/menehariya7.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/menehariya/menehariya8.jpg',
      ],
    ),
    ProjectItem(
      title: 'Tixolve Tech Solutions',
      category: 'Business',
      description:
      'Professional company portfolio application showcasing software development services, projects, and client testimonials.',
      technologies: ['Flutter', 'Provider'],
      appicon:
      'https://raw.githubusercontent.com/khetuab/asset_app/main/icons/tixolve10.png',
      screenshots: [
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/tix/tixolve1.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/tix/tixolve2.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/tix/tixolve3.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/tix/tixolve4.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/tix/tixolve5.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/tix/tixolve6.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/tix/tixolve7.jpg',
      ],
    ),
    ProjectItem(
      title: 'Fayda National ID Designer',
      category: 'Government',
      description:
      'National ID card design and processing application with image editing, OCR, and PDF generation.',
      technologies: ['Flutter', 'Get', 'API'],
      appicon:
      'https://raw.githubusercontent.com/khetuab/asset_app/main/icons/fayda.png',
      screenshots: [
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/fayda/fayda1.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/fayda/fayda2.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/fayda/fayda3.jpg',
      ],
    ),
    ProjectItem(
      title: 'Asset Management System',
      category: 'Enterprise',
      description:
      'Asset management application developed for INSA to efficiently manage organizational assets and inventory.',
      technologies: ['Flutter', 'Node.js', 'Glitch'],
      appicon:
      'https://raw.githubusercontent.com/khetuab/asset_app/main/icons/ess.png',
      screenshots: [
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ess/ess1.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ess/ess2.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ess/ess3.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ess/ess4.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ess/ess5.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ess/ess6.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ess/ess7.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ess/ess8.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ess/ess9.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ess/ess10.jpg',
      ],
    ),
    ProjectItem(
      title: 'E-Commerce Application',
      category: 'E-Commerce',
      description:
      'Modern shopping application featuring authentication, product catalog, cart, and order management.',
      technologies: ['Flutter', 'Firebase'],
      appicon:
      'https://raw.githubusercontent.com/khetuab/asset_app/main/icons/dinamart.jpg',
      screenshots: [
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ecommerce/ecommerce1.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ecommerce/ecommerce2.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ecommerce/ecommerce3.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ecommerce/ecommerce4.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ecommerce/ecommerce5.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ecommerce/ecommerce6.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ecommerce/ecommerce7.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/ecommerce/ecommerce8.jpg',
      ],
    ),
    ProjectItem(
      title: 'Book Store Management',
      category: 'Management',
      description:
      'Book inventory and sales management application with customer and stock tracking.',
      technologies: ['Flutter', 'Google Sheets'],
      appicon:
      'https://raw.githubusercontent.com/khetuab/asset_app/main/icons/arebgendak.png',
      screenshots: [
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/kitabbet/kitabbet1.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/kitabbet/kitabbet2.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/kitabbet/kitabbet3.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/kitabbet/kitabbet4.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/kitabbet/kitabbet5.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/kitabbet/kitabbet6.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/kitabbet/kitabbet7.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/kitabbet/kitabbet8.jpg',
      ],
    ),
    ProjectItem(
      title: 'Silent Scheduler',
      category: 'Utility',
      description:
      'Phone silent mode scheduler based on time and location with prayer time notifications.',
      technologies: ['Flutter', 'Location Services'],
      appicon:
      'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc1.jpg',
      screenshots: [
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc1.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc2.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc3.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc4.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc5.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc6.jpg',
      ],
    ),
    ProjectItem(
      title: 'Campus Events',
      category: 'Education',
      description:
      'Mobile application for browsing, creating, and attending campus events remotely.',
      technologies: ['Flutter'],
      appicon:
      'https://raw.githubusercontent.com/khetuab/asset_app/main/icons/events.jpg',
      screenshots: [
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc1.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc2.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc3.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc4.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc5.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/sielentsc/sielentsc6.jpg',
      ],
    ),
    ProjectItem(
      title: 'MediConnect',
      category: 'Healthcare',
      description:
      'Telemedicine platform connecting patients with doctors across Ethiopia.',
      technologies: ['Flutter', 'Firebase'],
      appicon:
      'https://raw.githubusercontent.com/khetuab/asset_app/main/icons/eduspark.png',
      screenshots: [
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/mediconnect/mediconnect1.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/mediconnect/mediconnect2.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/mediconnect/mediconnect3.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/mediconnect/mediconnect4.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/mediconnect/mediconnect5.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/mediconnect/mediconnect6.jpg',
      ],
    ),
    ProjectItem(
      title: 'EduSpark',
      category: 'Education',
      description:
      'Interactive e-learning application for secondary school students.',
      technologies: ['Flutter', 'Supabase'],
      appicon:
      'https://raw.githubusercontent.com/khetuab/asset_app/main/icons/logo.png',
      screenshots: [
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/eduspark/eduspark1.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/eduspark/eduspark2.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/eduspark/eduspark3.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/eduspark/eduspark4.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/eduspark/eduspark5.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/eduspark/eduspark6.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/eduspark/eduspark7.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/eduspark/eduspark8.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/eduspark/eduspark9.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/eduspark/eduspark10.jpg',
      ],
    ),
    ProjectItem(
      title: 'E-Learning UI Design',
      category: 'UI/UX',
      description:
      'Modern Flutter UI prototype for an e-learning platform focused on an intuitive user experience.',
      technologies: ['Figma'],
      appicon:
      'https://raw.githubusercontent.com/khetuab/asset_app/main/icons/uiux.png',
      screenshots: [
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning1.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning2.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning3.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning4.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning5.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning6.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning7.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning8.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning9.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning10.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning11.jpg',
        'https://raw.githubusercontent.com/khetuab/asset_app/main/screenshots/elearn/elearning12.jpg',
      ],
    ),
  ];

  static const testimonials = <TestimonialItem>[
    TestimonialItem(
      name: 'Ezaddin Bedru',
      company: 'Student',
      feedback:
      'Your strong analytical skills and quick problem-solving ability set you apart from others. It’s rare to see someone with such adaptability and efficiency. Stay focused and keep working hard—I am confident that within the next 10 years, you will be recognized as one of Ethiopia’s top programmers for your expertise and impact.',
      rating: 5,
    ),
    TestimonialItem(
      name: 'Kelemu',
      company: 'Student',
      feedback:
      'Your e-commerce project is impressive! The design is user-friendly, and the functionality demonstrates a strong understanding of the platform\'s requirements. Great work showcasing your technical and creative skills!',
      rating: 5,
    ),
  ];

  static const faqs = <FaqItem>[
    FaqItem(question: 'How long does a typical project take?', answer: 'Most mobile apps take 6–12 weeks depending on scope, from discovery to launch.'),
    FaqItem(question: 'Do you offer post-launch support?', answer: 'Yes — every project includes a support window, with extended maintenance plans available.'),
    FaqItem(question: 'Can you work with our existing backend?', answer: 'Absolutely. We regularly integrate with existing APIs, databases, and cloud infrastructure.'),
    FaqItem(question: 'Do you sign NDAs?', answer: 'Yes, we are happy to sign an NDA before any detailed discussion of your project.'),
  ];
}
