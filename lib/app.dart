import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/auth_controller.dart';
import 'controllers/customer_controller.dart';
import 'controllers/seller_controller.dart';
import 'data/memory/in_memory_auth_repository.dart';
import 'data/memory/in_memory_offer_repository.dart';
import 'data/memory/in_memory_request_repository.dart';
import 'screens/role_select_screen.dart';

// =============================================================================
// فایل: app.dart
// مسئولیت: این فایل «نقطه‌ی اتصال» کل برنامه است.
//
// ⭐️ مهم‌ترین فایل برای توسعه‌دهنده‌ای که می‌خواهد از MVP به نسخه‌ی واقعی برود:
//   وقتی به جای In-Memory Repository ها، پیاده‌سازی واقعی (Firebase/REST API)
//   آماده کردید، فقط سه خط زیر (ساخت Repository ها) را عوض کنید. بقیه‌ی کل
//   برنامه (همه‌ی صفحات، همه‌ی کنترلرها) بدون هیچ تغییری کار خواهند کرد،
//   چون کنترلرها فقط با Interface های AuthRepository/RequestRepository/
//   OfferRepository کار می‌کنند، نه با پیاده‌سازی مشخص.
//
//   مثال تغییر آینده:
//     final authRepository = FirebaseAuthRepository();
//     final requestRepository = FirestoreRequestRepository();
//     final offerRepository = FirestoreOfferRepository();
// =============================================================================

class PartMarketApp extends StatelessWidget {
  const PartMarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ---- ساخت Repository ها (فعلا نسخه‌ی حافظه‌ای/بدون سرور) ----
    final authRepository = InMemoryAuthRepository();
    final requestRepository = InMemoryRequestRepository();
    final offerRepository = InMemoryOfferRepository();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController(authRepository)),
        ChangeNotifierProvider(
          create: (_) => CustomerController(requestRepository, offerRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => SellerController(requestRepository, offerRepository),
        ),
      ],
      child: MaterialApp(
        title: 'بازار قطعات یدکی',
        debugShowCheckedModeBanner: false,
        // پشتیبانی از راست‌چین بودن رابط کاربری فارسی
        locale: const Locale('fa', 'IR'),
        theme: ThemeData(
          colorSchemeSeed: Colors.blueGrey,
          useMaterial3: true,
          // نکته: برای فونت فارسی زیباتر (مثلا وزیرمتن)، فونت را در
          // pubspec.yaml (بخش fonts) و assets/fonts/ اضافه کنید و اینجا
          // fontFamily: 'Vazirmatn' را ست کنید. فعلا از فونت پیش‌فرض
          // سیستم استفاده می‌شود تا وابستگی اضافه نداشته باشیم.
        ),
        builder: (context, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          );
        },
        home: const RoleSelectScreen(),
      ),
    );
  }
}
