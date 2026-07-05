import '../../core/models/part_request.dart';

// =============================================================================
// فایل: request_repository.dart  (Interface - قرارداد بین UI و منبع داده)
// مسئولیت: مشخص کردن عملیات لازم روی «درخواست‌های قطعه».
// نکته: مثل auth_repository.dart، این فایل فقط قرارداد است. پیاده‌سازی واقعی
//        در data/memory/in_memory_request_repository.dart قرار دارد و در آینده
//        می‌تواند با نسخه‌ی متصل به سرور جایگزین شود.
// =============================================================================

abstract class RequestRepository {
  Future<void> addRequest(PartRequest request);

  /// همه‌ی درخواست‌های باز (برای نمایش در داشبورد فروشنده)
  Future<List<PartRequest>> getOpenRequests();

  /// همه‌ی درخواست‌های یک مشتری خاص (باز و بسته)
  Future<List<PartRequest>> getRequestsByCustomer(String customerId);

  Future<PartRequest?> getRequestById(String requestId);

  /// وقتی مشتری یک پیشنهاد را می‌پذیرد، درخواست باید بسته (closed) شود
  Future<void> closeRequest(String requestId, String acceptedOfferId);
}
