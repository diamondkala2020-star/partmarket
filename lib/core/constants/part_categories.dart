// =============================================================================
// فایل: part_categories.dart
// مسئولیت: نگهداری لیست دسته‌بندی قطعات.
// نکته برای توسعه‌دهنده بعدی:
//   اگر خواستید یک دسته‌بندی جدید اضافه کنید (مثلا "قطعات تعلیق و فرمان")،
//   فقط کافیست یک مقدار جدید به enum زیر و یک برچسب فارسی متناظر به تابع
//   partCategoryLabel اضافه کنید. بقیه‌ی UI به‌طور خودکار آپدیت می‌شود.
// =============================================================================

enum PartCategory { engine, electrical, body }

/// برچسب فارسی هر دسته‌بندی برای نمایش در رابط کاربری
String partCategoryLabel(PartCategory category) {
  switch (category) {
    case PartCategory.engine:
      return 'قطعه موتوری';
    case PartCategory.electrical:
      return 'برق خودرو';
    case PartCategory.body:
      return 'بدنه خودرو';
  }
}
