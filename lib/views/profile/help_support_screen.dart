import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/themes/app_theme.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5DEB3),
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const CircleAvatar(
            backgroundColor: Color(0xFF6F4E37),
            child: Icon(Icons.arrow_back, color: Colors.white, size: 20),
          ),
        ),
        title: const Text(
          'Help & Support',
          style: TextStyle(
            color: Color(0xFF4B2E05),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Contact Options
            _buildContactCard(
              icon: Icons.phone,
              title: 'Call Us',
              subtitle: '+1 (555) 123-4567',
              color: Colors.green,
              onTap: () {},
            ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.2, end: 0),
            const SizedBox(height: 12),
            _buildContactCard(
              icon: Icons.email,
              title: 'Email Us',
              subtitle: 'support@brewcafe.com',
              color: Colors.blue,
              onTap: () {},
            ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.2, end: 0),
            const SizedBox(height: 12),
            _buildContactCard(
              icon: Icons.chat,
              title: 'Live Chat',
              subtitle: 'Chat with our support team',
              color: Colors.orange,
              onTap: () {},
            ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.2, end: 0),
            const SizedBox(height: 32),

            // FAQ Section
            const Text(
              'Frequently Asked Questions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4B2E05),
              ),
            ).animate().fadeIn(delay: 400.ms),
            const SizedBox(height: 16),
            _buildFAQItem(
              question: 'How do I track my order?',
              answer: 'You can track your order in the "My Orders" section. Click on any order to see its current status and delivery details.',
            ).animate().fadeIn(delay: 500.ms),
            _buildFAQItem(
              question: 'What payment methods do you accept?',
              answer: 'We accept all major credit cards, debit cards, and cash on delivery.',
            ).animate().fadeIn(delay: 600.ms),
            _buildFAQItem(
              question: 'Can I cancel my order?',
              answer: 'Yes, you can cancel your order within 5 minutes of placing it. After that, please contact our support team.',
            ).animate().fadeIn(delay: 700.ms),
            _buildFAQItem(
              question: 'Do you offer refunds?',
              answer: 'Yes, we offer full refunds if there\'s an issue with your order. Contact our support team for assistance.',
            ).animate().fadeIn(delay: 800.ms),
            _buildFAQItem(
              question: 'What are your delivery hours?',
              answer: 'We deliver from 8:00 AM to 10:00 PM, 7 days a week.',
            ).animate().fadeIn(delay: 900.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF4B2E05),
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Color(0xFFD2B48C),
        ),
      ),
    );
  }

  Widget _buildFAQItem({required String question, required String answer}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Theme(
        data: ThemeData(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          title: Text(
            question,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4B2E05),
            ),
          ),
          iconColor: const Color(0xFF6F4E37),
          collapsedIconColor: const Color(0xFF6F4E37),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(
                answer,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
