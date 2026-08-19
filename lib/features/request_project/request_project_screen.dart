import 'dart:math';

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/constants/app_colors.dart';
import '../../shared/widgets/gradient_button.dart';

class RequestProjectScreen extends StatefulWidget {
  const RequestProjectScreen({super.key});

  @override
  State<RequestProjectScreen> createState() => _RequestProjectScreenState();
}

class _RequestProjectScreenState extends State<RequestProjectScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _company = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _description = TextEditingController();

  String _projectType = 'Mobile App';
  String _budget = 'ETB 25,000 - ETB 30,000';
  String _timeline = '1–2 months';
  String? _attachmentName;

  static const _projectTypes = [
    'Mobile App',
    'Web App',
    'Backend/API',
    'UI/UX Design',
    'ERP System',
    'Other'
  ];
  static const _budgets = [
    '< ETB 25,000',
    'ETB 25,000 - ETB 30,000',
    'ETB 30,000 - ETB 50,000',
    'ETB 50,000+'
  ];
  static const _timelines = ['< 1 month', '1–2 months', '3–6 months', '6+ months'];

  Future<void> _pickAttachment() async {
    final result = await FilePicker.pickFiles();
    if (result != null && result.files.isNotEmpty) {
      setState(() => _attachmentName = result.files.first.name);
    }
  }

  // ==================== EMAIL SUBMISSION ====================
  Future<void> _submitAndSendEmail() async {
    const recipientEmail = 'Khattabflutter@gmail.com';
    final subject = 'New Project Request from ${_name.text}';

    final body = '''
📌 NEW PROJECT REQUEST

👤 Client Details:
• Name: ${_name.text}
• Company: ${_company.text.isNotEmpty ? _company.text : 'N/A'}
• Email: ${_email.text}
• Phone: ${_phone.text}

📊 Project Overview:
• Type: $_projectType
• Estimated Budget: $_budget
• Timeline: $_timeline
• Attachment: ${_attachmentName ?? 'None'}

📝 Description:
${_description.text}
''';

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: recipientEmail,
      query: {
        'subject': subject,
        'body': body,
      }.entries
          .where((e) => e.value.isNotEmpty)
          .map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
          .join('&'),
    );

    try {
      final launched = await launchUrl(
        emailUri,
        mode: LaunchMode.externalApplication,
      );

      if (launched && mounted) {
        _showSuccessDialog();
      } else if (!launched && mounted) {
        _showManualInstructions(recipientEmail, subject, body);
      }
    } catch (e) {
      if (mounted) {
        _showManualInstructions(recipientEmail, subject, body);
      }
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        icon: const Icon(Icons.check_circle, color: AppColors.primaryBlue, size: 48),
        title: const Text('Request Sent!'),
        content: const Text(
          'Your email app has been opened with your project details. Please send the email to complete your request!',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Return to previous screen
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  void _showManualInstructions(String email, String subject, String body) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Could Not Open Email App'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Please copy your details below and email them manually to:'),
              SelectableText(
                email,
                style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
              ),
              const SizedBox(height: 12),
              SelectableText(
                'Subject: $subject\n\n$body',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _name.dispose();
    _company.dispose();
    _email.dispose();
    _phone.dispose();
    _description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Request a Project')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 60),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Tell us about your project', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 6),
              Text(
                'Share a few details and our team will send a tailored quotation within 48 hours.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.midGray),
              ),
              const SizedBox(height: 24),
              _label('Full Name'),
              TextFormField(controller: _name, validator: _required),
              const SizedBox(height: 16),
              _label('Company (optional)'),
              TextFormField(controller: _company),
              const SizedBox(height: 16),
              _label('Email'),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                validator: (v) => (v == null || !v.contains('@')) ? 'Enter a valid email' : null,
              ),
              const SizedBox(height: 16),
              _label('Phone'),
              TextFormField(controller: _phone, keyboardType: TextInputType.phone, validator: _required),
              const SizedBox(height: 16),
              _label('Project Type'),
              _dropdown(_projectType, _projectTypes, (v) => setState(() => _projectType = v!)),
              const SizedBox(height: 16),
              _label('Estimated Budget'),
              _dropdown(_budget, _budgets, (v) => setState(() => _budget = v!)),
              const SizedBox(height: 16),
              _label('Timeline'),
              _dropdown(_timeline, _timelines, (v) => setState(() => _timeline = v!)),
              const SizedBox(height: 16),
              _label('Project Description'),
              TextFormField(
                controller: _description,
                maxLines: 5,
                validator: _required,
                decoration: const InputDecoration(hintText: 'What are you trying to build?'),
              ),
              const SizedBox(height: 16),
              _label('Attachment (optional)'),
              OutlinedButton.icon(
                onPressed: _pickAttachment,
                icon: const Icon(Icons.attach_file),
                label: Text(_attachmentName ?? 'Upload brief, design, or document'),
              ),
              const SizedBox(height: 30),
              GradientButton(
                label: 'Submit Request',
                icon: Icons.send_outlined,
                expand: true,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _submitAndSendEmail();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _required(String? v) => (v == null || v.isEmpty) ? 'Required' : null;

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
  );

  Widget _dropdown(String value, List<String> items, ValueChanged<String?> onChanged) {
    return DropdownButtonFormField<String>(
      value: value,
      items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
    );
  }
}