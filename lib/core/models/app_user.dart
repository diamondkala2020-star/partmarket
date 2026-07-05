// =============================================================================
// فایل: app_user.dart
// مسئولیت: تعریف مدل کاربر (مشتری یا فروشنده)
// نکته برای توسعه‌دهنده بعدی:
//   اگر خواستید فیلد جدیدی به پروفایل کاربر اضافه کنید (مثلا ایمیل، عکس پروفایل)،
//   فقط همین فایل را ویرایش کنید. بقیه‌ی برنامه از طریق همین کلاس با کاربر کار می‌کند.
// =============================================================================

/// نقش کاربر در سیستم: مشتری (کسی که قطعه می‌خواهد) یا فروشنده (لوازم‌یدکی‌فروش)
enum UserRole { customer, seller }

class AppUser {
  final String id;
  final String name;
  final String phone;
  final UserRole role;

  // این دو فیلد فقط برای فروشنده پر می‌شوند.
  // نکته مهم امنیتی/تجاری: این اطلاعات تا زمان نهایی‌شدن معامله نباید به مشتری نمایش داده شود.
  final String? storeName;
  final String? storeAddress;

  AppUser({
    required this.id,
    required this.name,
    required this.phone,
    required this.role,
    this.storeName,
    this.storeAddress,
  });

  bool get isSeller => role == UserRole.seller;
  bool get isCustomer => role == UserRole.customer;
}
