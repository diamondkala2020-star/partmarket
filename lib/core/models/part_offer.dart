// =============================================================================
// فایل: part_offer.dart
// مسئولیت: مدل «پیشنهاد قیمت» که فروشنده روی یک درخواست ثبت می‌کند.
// نکته برای توسعه‌دهنده بعدی:
//   اطلاعات فروشنده (نام فروشگاه، تلفن، آدرس) عمداً داخل خود پیشنهاد کپی شده
//   (به‌جای فقط sellerId) تا در آینده اگر فروشنده پروفایلش را عوض کرد،
//   تاریخچه‌ی پیشنهادهای قبلی دستکاری نشود. این یک تصمیم طراحی رایج در
//   سیستم‌های مالی/تراکنشی است (snapshot کردن اطلاعات در لحظه‌ی معامله).
// =============================================================================

enum OfferStatus { pending, accepted, rejected }

class PartOffer {
  final String id;
  final String requestId;
  final String sellerId;

  // این سه فیلد تا زمان پرداخت/نهایی‌شدن معامله نباید به مشتری نمایش داده شوند.
  // منطق مخفی‌سازی در لایه‌ی UI (نه اینجا) پیاده‌سازی می‌شود - نگاه کنید به
  // screens/customer/request_offers_screen.dart
  final String sellerStoreName;
  final String sellerPhone;
  final String sellerAddress;

  final String partName;
  final String partBrand;
  final double price;
  final DateTime createdAt;
  OfferStatus status;

  PartOffer({
    required this.id,
    required this.requestId,
    required this.sellerId,
    required this.sellerStoreName,
    required this.sellerPhone,
    required this.sellerAddress,
    required this.partName,
    required this.partBrand,
    required this.price,
    DateTime? createdAt,
    this.status = OfferStatus.pending,
  }) : createdAt = createdAt ?? DateTime.now();
}
