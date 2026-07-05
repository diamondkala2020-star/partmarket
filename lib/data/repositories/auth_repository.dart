import '../../core/models/app_user.dart';

// =============================================================================
// فایل: auth_repository.dart  (این یک "قرارداد/Interface" است، نه پیاده‌سازی)
// مسئولیت: مشخص کردن اینکه هر منبع داده‌ی احراز هویت (چه حافظه‌ی موقت،
//           چه Firebase، چه سرور اختصاصی در آینده) چه متدهایی باید داشته باشد.
//
// نکته‌ی حیاتی برای توسعه‌دهنده بعدی (این مهم‌ترین توضیح کل پروژه است):
//   وقتی می‌خواهید این اپ MVP را به یک سیستم واقعی با سرور/دیتابیس ارتقا دهید:
//   1) یک کلاس جدید مثل FirebaseAuthRepository بسازید که این کلاس abstract
//      را implement کند (در پوشه‌ی data/remote/ مثلا).
//   2) در فایل main.dart، فقط خط ساخت InMemoryAuthRepository را با
//      FirebaseAuthRepository عوض کنید.
//   3) هیچ فایل دیگری در کل برنامه (نه صفحات، نه ویجت‌ها) نیازی به تغییر ندارد،
//      چون همه از طریق همین Interface با سیستم احراز هویت کار می‌کنند.
// =============================================================================

abstract class AuthRepository {
  /// ثبت‌نام کاربر جدید. اگر role برابر seller باشد، storeName و storeAddress
  /// الزامی هستند.
  Future<AppUser> register({
    required String name,
    required String phone,
    required UserRole role,
    String? storeName,
    String? storeAddress,
  });

  /// ورود با شماره تلفن (در MVP بدون رمز عبور و بدون پیامک تایید - ساده‌سازی عمدی)
  Future<AppUser?> login(String phone);

  /// کاربری که هم‌اکنون وارد شده (اگر کسی وارد نشده، null برمی‌گرداند)
  AppUser? get currentUser;

  Future<void> logout();
}
