import 'package:flutter/material.dart';
import '../core/models/app_user.dart';
import 'auth/login_screen.dart';

// =============================================================================
// فایل: role_select_screen.dart
// مسئولیت: اولین صفحه‌ای که کاربر می‌بیند - انتخاب اینکه به عنوان
//           "مشتری" یا "فروشنده" وارد شود.
// نکته: بخش مدیریت (Admin) طبق تصمیم فعلی پروژه در این نسخه MVP پیاده‌سازی
//        نشده است. برای اضافه کردنش در آینده، یک دکمه‌ی سوم اینجا و یک
//        پوشه‌ی جدید screens/admin/ اضافه کنید.
// =============================================================================

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.build_circle, size: 90, color: Colors.blueGrey),
              const SizedBox(height: 16),
              const Text(
                'بازار قطعات یدکی',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                'نسخه آزمایشی (MVP)',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 48),
              _RoleButton(
                label: 'ورود به عنوان مشتری',
                icon: Icons.person,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginScreen(role: UserRole.customer),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _RoleButton(
                label: 'ورود به عنوان فروشنده',
                icon: Icons.storefront,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginScreen(role: UserRole.seller),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _RoleButton({required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(label, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
