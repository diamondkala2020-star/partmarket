import '../../core/models/part_offer.dart';

// =============================================================================
// فایل: offer_repository.dart  (Interface - قرارداد بین UI و منبع داده)
// مسئولیت: مشخص کردن عملیات لازم روی «پیشنهادهای قیمت فروشنده».
// =============================================================================

abstract class OfferRepository {
  Future<void> addOffer(PartOffer offer);

  /// همه‌ی پیشنهادهای ثبت‌شده روی یک درخواست خاص (برای نمایش به مشتری)
  Future<List<PartOffer>> getOffersForRequest(String requestId);

  /// همه‌ی پیشنهادهایی که یک فروشنده خاص داده (برای داشبورد خودش)
  Future<List<PartOffer>> getOffersBySeller(String sellerId);

  Future<PartOffer?> getOfferById(String offerId);

  /// وقتی مشتری یک پیشنهاد را قبول می‌کند: وضعیت آن accepted و بقیه‌ی
  /// پیشنهادهای همان درخواست rejected می‌شوند.
  Future<void> acceptOffer(String offerId, String requestId);
}
