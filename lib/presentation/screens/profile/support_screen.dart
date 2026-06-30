import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Support'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHeader(),

          const SizedBox(height: 20),

          _buildSupportTile(
            icon: Icons.help_outline,
            title: 'FAQ',
            subtitle: 'Frequently Asked Questions',
            onTap: () {},
          ),

          _buildSupportTile(
            icon: Icons.bug_report_outlined,
            title: 'Report a Bug',
            subtitle: 'Send bug details to support team',
            onTap: () {},
          ),

          _buildSupportTile(
            icon: Icons.feedback_outlined,
            title: 'Send Feedback',
            subtitle: 'Help us improve SmartQr',
            onTap: () {},
          ),

          _buildSupportTile(
            icon: Icons.email_outlined,
            title: 'Contact Support',
            subtitle: 'support@smartqr.app',
            onTap: () {},
          ),

          _buildSupportTile(
            icon: Icons.chat_outlined,
            title: 'Live Chat',
            subtitle: 'Coming Soon',
            onTap: () {},
          ),

          _buildSupportTile(
            icon: Icons.policy_outlined,
            title: 'Privacy Policy',
            subtitle: 'Read privacy policy',
            onTap: () {},
          ),

          _buildSupportTile(
            icon: Icons.description_outlined,
            title: 'Terms & Conditions',
            subtitle: 'Read terms and conditions',
            onTap: () {},
          ),

          const SizedBox(height: 30),

          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: const [
                  Icon(
                    Icons.support_agent,
                    size: 50,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Need Help?',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Our support team is ready to help you.',
                    textAlign:
                        TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: const [
            Icon(
              Icons.support_agent,
              size: 60,
            ),
            SizedBox(height: 10),
            Text(
              'SmartQr Support Center',
              style: TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Get help, report issues, and send feedback.',
              textAlign:
                  TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSupportTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      margin:
          const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing:
            const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}