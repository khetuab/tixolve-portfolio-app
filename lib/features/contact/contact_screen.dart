import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/gradient_button.dart';
import '../../shared/widgets/section_widgets.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  // ==================== UNIVERSAL WEB LAUNCHER ====================
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        _showManualInstructions(url);
      }
    } catch (e) {
      print('🔥 Launch error for $url: $e');
      if (mounted) {
        _showManualInstructions(url);
      }
    }
  }

  // ==================== TELEGRAM ====================
  Future<void> _launchTelegram(String username) async {
    final Uri appUri = Uri.parse('tg://resolve?domain=$username');
    final Uri webUri = Uri.parse('https://t.me/$username');

    try {
      // 1. Try launching Telegram App directly
      bool launched = await launchUrl(appUri, mode: LaunchMode.externalApplication);

      // 2. Fall back to t.me web link
      if (!launched) {
        launched = await launchUrl(webUri, mode: LaunchMode.externalApplication);
      }

      if (!launched && mounted) {
        _showManualInstructions(
          webUri.toString(),
          appName: 'Telegram',
          instructions: '''
To contact us on Telegram:

1. Open the Telegram app
2. Search for @$username
3. Or open this link in your browser:
   t.me/$username''',
        );
      }
    } catch (e) {
      // If native app scheme fails, try browser launch directly
      try {
        await launchUrl(webUri, mode: LaunchMode.externalApplication);
      } catch (_) {
        if (mounted) {
          _showManualInstructions(
            webUri.toString(),
            appName: 'Telegram',
            instructions: '''
To contact us on Telegram:

1. Open the Telegram app
2. Search for @$username
3. Or open this link in your browser:
   t.me/$username''',
          );
        }
      }
    }
  }

  // ==================== FACEBOOK ====================
  Future<void> _launchFacebook(String page) async {
    final Uri appUri = Uri.parse('fb://page/$page');
    final Uri webUri = Uri.parse('https://facebook.com/$page');

    try {
      // 1. Try launching Facebook App directly
      bool launched = await launchUrl(appUri, mode: LaunchMode.externalApplication);

      // 2. Fall back to standard Facebook browser link
      if (!launched) {
        launched = await launchUrl(webUri, mode: LaunchMode.externalApplication);
      }

      if (!launched && mounted) {
        _showManualInstructions(
          webUri.toString(),
          appName: 'Facebook',
          instructions: '''
To contact us on Facebook:

1. Open the Facebook app
2. Search for "$page"
3. Or open this link in your browser:
   facebook.com/$page''',
        );
      }
    } catch (e) {
      try {
        await launchUrl(webUri, mode: LaunchMode.externalApplication);
      } catch (_) {
        if (mounted) {
          _showManualInstructions(
            webUri.toString(),
            appName: 'Facebook',
            instructions: '''
To contact us on Facebook:

1. Open the Facebook app
2. Search for "$page"
3. Or open this link in your browser:
   facebook.com/$page''',
          );
        }
      }
    }
  }

  // ==================== GOOGLE MAPS ====================
  Future<void> _launchMaps(String location) async {
    // Universal maps format (works smoothly on both Android & iOS)
    final Uri mapsUri = Uri.parse('https://www.google.com/maps/search/?api=1&query=$location');

    try {
      final launched = await launchUrl(mapsUri, mode: LaunchMode.externalApplication);
      if (!launched && mounted) {
        _showManualInstructions(
          mapsUri.toString(),
          appName: 'Google Maps',
          instructions: '''
To find us on Google Maps:

1. Open Google Maps app
2. Search for "$location"''',
        );
      }
    } catch (e) {
      if (mounted) {
        _showManualInstructions(
          mapsUri.toString(),
          appName: 'Google Maps',
          instructions: '''
To find us on Google Maps:

1. Open Google Maps app
2. Search for "$location"''',
        );
      }
    }
  }

  // ==================== EMAIL ====================
  Future<void> _sendEmail(String email, {String subject = '', String body = ''}) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      query: {
        'subject': subject,
        'body': body,
      }.entries
          .where((e) => e.value.isNotEmpty)
          .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
          .join('&'),
    );

    try {
      final launched = await launchUrl(emailUri, mode: LaunchMode.externalApplication);
      if (launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Opening email app...')),
        );
      } else if (!launched && mounted) {
        _showManualInstructions(
          email,
          appName: 'Email',
          instructions: '''
To email us:

Open your email app and send to:
$email

Subject: $subject''',
        );
      }
    } catch (e) {
      if (mounted) {
        _showManualInstructions(
          email,
          appName: 'Email',
          instructions: '''
To email us:

Open your email app and send to:
$email

Subject: $subject''',
        );
      }
    }
  }

  // ==================== PHONE ====================
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    try {
      final launched = await launchUrl(phoneUri, mode: LaunchMode.externalApplication);
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Please call: $phoneNumber')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not make call: $e')),
        );
      }
    }
  }

  // ==================== MANUAL INSTRUCTIONS DIALOG ====================
  void _showManualInstructions(String url, {String appName = '', String instructions = ''}) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(appName.isNotEmpty ? 'Contact on $appName' : 'Cannot Open Link'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (instructions.isNotEmpty) ...[
                Text(instructions),
                const SizedBox(height: 12),
              ],
              Text(
                'Link: $url',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
                softWrap: true,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _copyToClipboard(url);
            },
            child: const Text('Copy Link'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _copyToClipboard(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('📋 Copied to clipboard!\n$text'),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            title: const Text('Contact'),
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          ),
          const SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Let\'s Build Something',
              subtitle: 'We usually reply within one business day.',
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // Phone
                  _contactTile(
                    context,
                    Icons.phone_outlined,
                    'Phone',
                    '+251 906464607',
                        () => _makePhoneCall('+251906464607'),
                  ),
                  const SizedBox(height: 12),

                  // Email
                  _contactTile(
                    context,
                    Icons.email_outlined,
                    'Email',
                    'Khattabflutter@gmail.com',
                        () => _sendEmail(
                      'Khattabflutter@gmail.com',
                      subject: 'Inquiry from Portfolio App',
                      body: 'Hello,\n\nI would like to get in touch regarding...\n\nRegards,\n',
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Location
                  _contactTile(
                    context,
                    Icons.location_on_outlined,
                    'Location',
                    'Dessie, Ethiopia',
                        () => _launchMaps('Dessie, Ethiopia'),
                  ),
                  const SizedBox(height: 20),

                  // Social buttons
                  Row(
                    children: [
                      Expanded(
                        child: _socialButton(
                          context,
                          Icons.telegram,
                          'Telegram',
                              () => _launchTelegram('sensinbakikalan'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _socialButton(
                          context,
                          Icons.facebook,
                          'Facebook',
                              () => _launchFacebook('tixolve'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _socialButton(
                          context,
                          Icons.business_center_outlined,
                          'LinkedIn',
                              () => _launchURL('https://linkedin.com/company/tixolve'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _socialButton(
                          context,
                          Icons.code,
                          'GitHub',
                              () => _launchURL('https://github.com/your-repo'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  Text(
                    'Send a Message',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 14),

                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: const InputDecoration(hintText: 'Your name'),
                          validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(hintText: 'Email address'),
                          keyboardType: TextInputType.emailAddress,
                          validator: (v) => (v == null || !v.contains('@')) ? 'Enter a valid email' : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _messageController,
                          decoration: const InputDecoration(hintText: 'Your message'),
                          maxLines: 4,
                          validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
                        ),
                        const SizedBox(height: 18),
                        GradientButton(
                          label: 'Send Message',
                          icon: Icons.send_outlined,
                          expand: true,
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              _sendEmail(
                                'Khattabflutter@gmail.com',
                                subject: 'Portfolio Contact: ${_nameController.text}',
                                body: '''
Name: ${_nameController.text}
Email: ${_emailController.text}

Message:
${_messageController.text}
''',
                              );
                              _formKey.currentState!.reset();
                              _nameController.clear();
                              _emailController.clear();
                              _messageController.clear();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contactTile(
      BuildContext context,
      IconData icon,
      String label,
      String value,
      VoidCallback onTap,
      ) {
    return SoftCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primaryBlue),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(color: AppColors.midGray, fontSize: 12),
              ),
              Text(
                value,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _socialButton(
      BuildContext context,
      IconData icon,
      String label,
      VoidCallback onTap,
      ) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}