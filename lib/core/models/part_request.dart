import '../constants/part_categories.dart';

// =============================================================================
// فایل: part_request.dart
// مسئولیت: مدل «درخواست قطعه» که مشتری ثبت می‌کند.
// نکته برای توسعه‌دهنده بعدی:
//   اگر خواستید فیلد جدیدی به فرم سفارش مشتری اضافه کنید (مثلا شماره VIN خودرو)،
//   ابتدا اینجا فیلد را اضافه کنید، بعد در screens/customer/new_request_screen.dart
//   ورودی مربوطه را به فرم اضافه کنید.
// =============================================================================

/// وضعیت یک درخواست:
/// open   -> هنوز باز است و فروشنده‌ها می‌توانند پیشنهاد بدهند
/// closed -> مشتری یکی از پیشنهادها را نهایی کرده و معامله بسته شده است
enum RequestStatus { open, closed }

class PartRequest {
  final String id;
  final String customerId;
  final String carBrand;
  final String carModel;
  final int carYear;
  final PartCategory category;
  final String description;
  final String? imagePath; // مسیر عکس محلی (در MVP فقط روی دستگاه ذخیره می‌شود)
  final DateTime createdAt;
  RequestStatus status;

  // وقتی معامله بسته می‌شود، شناسه‌ی پیشنهاد برنده اینجا ذخیره می‌شود
  String? acceptedOfferId;

  PartRequest({
    required this.id,
    required this.customerId,
    required this.carBrand,
    required this.carModel,
    required this.carYear,
    required this.category,
    required this.description,
    this.imagePath,
    DateTime? createdAt,
    this.status = RequestStatus.open,
    this.acceptedOfferId,
  }) : createdAt = createdAt ?? DateTime.now();

  bool get isOpen => status == RequestStatus.open;
}
