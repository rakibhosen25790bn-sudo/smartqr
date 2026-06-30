import 'package:flutter/material.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Terms & Conditions',
        ),
        centerTitle: true,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              'SmartQr Terms & Conditions',
              style: TextStyle(
                fontSize: 22,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            _SectionTitle(
              title: '1. Acceptance of Terms',
            ),

            Text(
              'By using SmartQr, you agree to comply with and be bound by these Terms and Conditions.',
            ),

            SizedBox(height: 20),

            _SectionTitle(
              title: '2. User Accounts',
            ),

            Text(
              'Users are responsible for maintaining the confidentiality of their account credentials.',
            ),

            SizedBox(height: 20),

            _SectionTitle(
              title: '3. QR Content Responsibility',
            ),

            Text(
              'Users are solely responsible for the content stored, shared, or generated through QR codes.',
            ),

            SizedBox(height: 20),

            _SectionTitle(
              title: '4. Premium Subscription',
            ),

            Text(
              'Premium features require an active subscription. Subscription fees are non-refundable unless required by law.',
            ),

            SizedBox(height: 20),

            _SectionTitle(
              title: '5. Privacy & Security',
            ),

            Text(
              'SmartQr uses industry-standard security measures to protect user data.',
            ),

            SizedBox(height: 20),

            _SectionTitle(
              title: '6. Prohibited Activities',
            ),

            Text(
              'Users may not use SmartQr for illegal, harmful, or abusive activities.',
            ),

            SizedBox(height: 20),

            _SectionTitle(
              title: '7. Termination',
            ),

            Text(
              'We reserve the right to suspend or terminate accounts that violate these terms.',
            ),

            SizedBox(height: 20),

            _SectionTitle(
              title: '8. Changes to Terms',
            ),

            Text(
              'These terms may be updated from time to time. Continued use of the app indicates acceptance of the updated terms.',
            ),

            SizedBox(height: 20),

            _SectionTitle(
              title: '9. Contact Us',
            ),

            Text(
              'For questions regarding these Terms & Conditions, please contact our support team.',
            ),

            SizedBox(height: 30),

            Center(
              child: Text(
                'Last Updated: June 2026',
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}