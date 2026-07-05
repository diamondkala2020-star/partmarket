import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../core/models/app_user.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_text_field.dart';
import '../customer/customer_home_screen.dart';
import '../seller/seller_home_screen.dart';
import 'register_screen.dart';

// =============================================================================
// فایل: login_screen.dart
// مسئولیت: ورود کاربر با شماره تلفن. اگر کاربر قبلا ثبت‌نام نکرده باشد،
//           به صفحه‌ی ثبت‌نام همان نقش (مشتری/فروشنده) هدایت می‌شود.
// =============================================================================

class LoginScreen extends StatefulWidget {
  final UserRole role;
  const LoginScreen({super.key, required this.role});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneController = TextEditingController();

  bool get _isCustomer => widget.role == UserRole.customer;

  @override
  Widget build(BuildContext context) {
    final authController = context.watch<AuthController>();

    return Scaffold(
      appBar: AppBar(title: Text(_isCustomer ? 'ورود مشتری' : 'ورود فروشنده')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            AppTextField(
              controller: _phoneController,
              label: 'شماره تماس',
              keyboardType: TextInputType.phone,
            ),
            if (authController.errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  authController.errorMessage!,
                  textAlign: TextAlign.right,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            const SizedBox(height: 16),
            AppButton(
              label: 'ورود',
              isLoading: authController.isLoading,
              onPressed: () async {
                final success = await authController.login(_phoneController.text.trim());
                if (success && context.mounted) {
                  _goToDashboard(context);
                }
              },
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RegisterScreen(role: widget.role),
                ),
              ),
              child: const Text('حساب ندارید؟ ثبت‌نام کنید'),
            ),
          ],
        ),
      ),
    );
  }

  void _goToDashboard(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => _isCustomer ? const CustomerHomeScreen() : const SellerHomeScreen(),
      ),
    );
  }
}
