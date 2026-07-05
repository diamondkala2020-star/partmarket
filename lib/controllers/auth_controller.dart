import 'package:flutter/foundation.dart';
import '../core/models/app_user.dart';
import '../data/repositories/auth_repository.dart';

// =============================================================================
// فایل: auth_controller.dart
// مسئولیت: واسط بین رابط کاربری (صفحات ثبت‌نام/ورود) و AuthRepository.
//
// چرا این لایه‌ی جدا لازم است؟
//   صفحات UI هیچ‌وقت مستقیم با Repository کار نمی‌کنند. اگر فردا بخواهید
//   قانون جدیدی اضافه کنید (مثلا: "فروشنده باید حتما آدرس فروشگاه را وارد
//   کند وگرنه ثبت‌نام رد شود")، این منطق را اینجا می‌نویسید، نه در فایل UI.
//   این باعث می‌شود صفحات UI ساده و تمیز بمانند و فقط مسئول نمایش باشند.
// =============================================================================

class AuthController extends ChangeNotifier {
  final AuthRepository _repository;
  String? errorMessage;
  bool isLoading = false;

  AuthController(this._repository);

  AppUser? get currentUser => _repository.currentUser;

  Future<bool> register({
    required String name,
    required String phone,
    required UserRole role,
    String? storeName,
    String? storeAddress,
  }) async {
    errorMessage = null;

    // اعتبارسنجی ساده - قابل گسترش در آینده
    if (name.trim().isEmpty || phone.trim().isEmpty) {
      errorMessage = 'نام و شماره تماس الزامی است.';
      notifyListeners();
      return false;
    }
    if (role == UserRole.seller &&
        (storeName == null || storeName.trim().isEmpty)) {
      errorMessage = 'نام فروشگاه برای فروشنده الزامی است.';
      notifyListeners();
      return false;
    }

    isLoading = true;
    notifyListeners();

    await _repository.register(
      name: name,
      phone: phone,
      role: role,
      storeName: storeName,
      storeAddress: storeAddress,
    );

    isLoading = false;
    notifyListeners();
    return true;
  }

  Future<bool> login(String phone) async {
    errorMessage = null;
    isLoading = true;
    notifyListeners();

    final user = await _repository.login(phone);

    isLoading = false;
    if (user == null) {
      errorMessage = 'کاربری با این شماره یافت نشد. ابتدا ثبت‌نام کنید.';
    }
    notifyListeners();
    return user != null;
  }

  Future<void> logout() async {
    await _repository.logout();
    notifyListeners();
  }
}
