import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
          // صورة المستخدم
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[200],
              border: Border.all(
                color: Colors.pink,
                width: 3,
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.person,
                size: 80,
                color: Colors.pink,
              ),
            ),
          ),
          const SizedBox(height: 16),
          // اسم المستخدم
          const Text(
            'Maria Zaid',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          // البريد الإلكتروني
          Text(
            'mariagm@example.com',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 24),
          // أقسام الملف الشخصي
          _buildProfileSection(
            context: context,
            title: 'معلوماتي الشخصية',
            icon: Icons.person_outline,
            onTap: () {
              // الانتقال إلى صفحة المعلومات الشخصية
            },
          ),
          _buildProfileSection(
            context: context,
            title: 'طلباتي',
            icon: Icons.shopping_bag_outlined,
            onTap: () {
              // الانتقال إلى صفحة الطلبات
            },
          ),
          _buildProfileSection(
            context: context,
            title: 'العناوين',
            icon: Icons.location_on_outlined,
            onTap: () {
              // الانتقال إلى صفحة العناوين
            },
          ),
          _buildProfileSection(
            context: context,
            title: 'طرق الدفع',
            icon: Icons.credit_card_outlined,
            onTap: () {
              // الانتقال إلى صفحة طرق الدفع
            },
          ),
          _buildProfileSection(
            context: context,
            title: 'الإشعارات',
            icon: Icons.notifications_outlined,
            onTap: () {
              // الانتقال إلى صفحة الإشعارات
            },
          ),
          _buildProfileSection(
            context: context,
            title: 'الإعدادات',
            icon: Icons.settings_outlined,
            onTap: () {
              // الانتقال إلى صفحة الإعدادات
            },
          ),
          _buildProfileSection(
            context: context,
            title: 'مساعدة',
            icon: Icons.help_outline,
            onTap: () {
              // الانتقال إلى صفحة المساعدة
            },
          ),
          const SizedBox(height: 16),
          // زر تسجيل الخروج
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                // تسجيل الخروج
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('تسجيل الخروج'),
                    content:
                        const Text('هل أنت متأكد من رغبتك في تسجيل الخروج؟'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text('إلغاء'),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          // تنفيذ تسجيل الخروج
                        },
                        child: const Text('تسجيل الخروج'),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.logout),
              label: const Text('تسجيل الخروج'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: Colors.red[300]!),
                foregroundColor: Colors.red[300],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection({
    required BuildContext context,
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.pink[700]),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
