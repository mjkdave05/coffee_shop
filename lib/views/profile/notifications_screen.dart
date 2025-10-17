import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/themes/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool orderUpdates = true;
  bool promotions = true;
  bool newProducts = false;
  bool newsletter = false;
  bool pushNotifications = true;
  bool emailNotifications = true;
  bool smsNotifications = false;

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
          'Notifications',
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
            _buildSection(
              title: 'Notification Types',
              children: [
                _buildSwitchTile(
                  title: 'Order Updates',
                  subtitle: 'Get notified about your order status',
                  value: orderUpdates,
                  onChanged: (value) => setState(() => orderUpdates = value),
                  icon: Icons.shopping_bag,
                ),
                _buildSwitchTile(
                  title: 'Promotions & Offers',
                  subtitle: 'Receive special deals and discounts',
                  value: promotions,
                  onChanged: (value) => setState(() => promotions = value),
                  icon: Icons.local_offer,
                ),
                _buildSwitchTile(
                  title: 'New Products',
                  subtitle: 'Be the first to know about new items',
                  value: newProducts,
                  onChanged: (value) => setState(() => newProducts = value),
                  icon: Icons.new_releases,
                ),
                _buildSwitchTile(
                  title: 'Newsletter',
                  subtitle: 'Weekly coffee tips and recipes',
                  value: newsletter,
                  onChanged: (value) => setState(() => newsletter = value),
                  icon: Icons.email,
                ),
              ],
            ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.2, end: 0),
            const SizedBox(height: 24),
            _buildSection(
              title: 'Notification Channels',
              children: [
                _buildSwitchTile(
                  title: 'Push Notifications',
                  subtitle: 'Receive notifications on your device',
                  value: pushNotifications,
                  onChanged: (value) => setState(() => pushNotifications = value),
                  icon: Icons.notifications_active,
                ),
                _buildSwitchTile(
                  title: 'Email Notifications',
                  subtitle: 'Receive updates via email',
                  value: emailNotifications,
                  onChanged: (value) => setState(() => emailNotifications = value),
                  icon: Icons.email_outlined,
                ),
                _buildSwitchTile(
                  title: 'SMS Notifications',
                  subtitle: 'Get text messages for important updates',
                  value: smsNotifications,
                  onChanged: (value) => setState(() => smsNotifications = value),
                  icon: Icons.sms,
                ),
              ],
            ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.2, end: 0),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(16),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF4B2E05),
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF5DEB3).withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF6F4E37),
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF4B2E05),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF6F4E37),
          ),
        ],
      ),
    );
  }
}
