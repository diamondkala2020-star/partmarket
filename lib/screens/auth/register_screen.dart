import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../core/models/app_user.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_text_field.dart';
import '../customer/customer_home_screen.dart';
import '../seller/seller_home_screen.dart';

// =============================================================================
// فایل: register_screen.dart
// مسئولیت: ثبت‌نام کاربر جدید. اگر role برابر seller باشد، فیلدهای اضافی
//           (نام فروشگاه، آدرس فروشگاه) نمایش داده می‌شود.
// نکته: اعتبارسنجی واقعی (اجباری بودن فیلدها) در AuthController انجام
//        می‌شود، نه اینجا؛ این صفحه فقط ورودی‌ها را جمع‌آوری و ارسال می‌کند.
// =============================================================================

class RegisterScreen extends StatefulWidget {
  final UserRole role;
  const RegisterScreen({super.key, required this.role});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _storeNameController = TextEditingController();
  final _storeAddressController = TextEditingController();

  bool get _isCustomer => widget.role == UserRole.customer;

  @override
  Widget build(BuildContext context) {
    final authController = context.watch<AuthController>();

    return Scaffold(
      appBar: AppBar(title: Text(_isCustomer ? 'ثبت‌نام مشتری' : 'ثبت‌نام فروشنده')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(controller: _nameController, label: 'نام و نام خانوادگی'),
            AppTextField(
              controller: _phoneController,
              label: 'شماره تماس',
              keyboardType: TextInputType.phone,
            ),
            if (!_isCustomer) ...[
              AppTextField(controller: _storeNameController, label: 'نام فروشگاه'),
              AppTextField(controller: _storeAddressController, label: 'آدرس فروشگاه'),
            ],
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
              label: 'ثبت‌نام',
              isLoading: authController.isLoading,
              onPressed: () async {
                final success = await authController.register(
                  name: _nameController.text.trim(),
                  phone: _phoneController.text.trim(),
                  role: widget.role,
                  storeName: _isCustomer ? null : _storeNameController.text.trim(),
                  storeAddress: _isCustomer ? null : _storeAddressController.text.trim(),
                );
                if (success && context.mounted) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          _isCustomer ? const CustomerHomeScreen() : const SellerHomeScreen(),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
