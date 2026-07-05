import 'package:uuid/uuid.dart';
import '../../core/models/app_user.dart';
import '../repositories/auth_repository.dart';

// =============================================================================
// فایل: in_memory_auth_repository.dart
// مسئولیت: پیاده‌سازی موقت AuthRepository که هیچ سروری ندارد؛ کاربران فقط
//           در حافظه‌ی برنامه (RAM) نگهداری می‌شوند و با بستن اپ پاک می‌شوند.
//
// ⚠️ این فایل عمداً ساده و بدون امنیت واقعی است (بدون رمز عبور، بدون OTP).
//    هدف فقط تست جریان کار (Flow) برنامه است، نه استفاده‌ی واقعی کاربران.
//
// نکته برای توسعه‌دهنده بعدی: وقتی خواستید احراز هویت واقعی (مثلا با پیامک
// تایید) اضافه کنید، این فایل را با یک کلاس جدید (مثلا SmsAuthRepository)
// جایگزین کنید که همان AuthRepository را implement می‌کند.
// =============================================================================

class InMemoryAuthRepository implements AuthRepository {
  final List<AppUser> _users = [];
  AppUser? _currentUser;
  final _uuid = const Uuid();

  @override
  AppUser? get currentUser => _currentUser;

  @override
  Future<AppUser> register({
    required String name,
    required String phone,
    required UserRole role,
    String? storeName,
    String? storeAddress,
  }) async {
    final user = AppUser(
      id: _uuid.v4(),
      name: name,
      phone: phone,
      role: role,
      storeName: storeName,
      storeAddress: storeAddress,
    );
    _users.add(user);
    _currentUser = user;
    return user;
  }

  @override
  Future<AppUser?> login(String phone) async {
    final matches = _users.where((u) => u.phone == phone);
    if (matches.isEmpty) return null;
    _currentUser = matches.first;
    return _currentUser;
  }

  @override
  Future<void> logout() async {
    _currentUser = null;
  }
}
