import 'package:flutter/material.dart';

// =============================================================================
// فایل: app_button.dart
// مسئولیت: یک دکمه‌ی استاندارد برای کل برنامه. اگر بخواهید ظاهر همه‌ی
//           دکمه‌های اصلی برنامه را عوض کنید (رنگ، گردی گوشه‌ها و...)،
//           فقط همین یک فایل را ویرایش کنید.
// =============================================================================

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color? color;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? Theme.of(context).colorScheme.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: isLoading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
              )
            : Text(label, style: const TextStyle(fontSize: 16, color: Colors.white)),
      ),
    );
  }
}
