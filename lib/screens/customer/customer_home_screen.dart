import 'package:flutter/material.dart';
import 'my_requests_screen.dart';
import 'new_request_screen.dart';

// =============================================================================
// فایل: customer_home_screen.dart
// مسئولیت: داشبورد اصلی مشتری با دو بخش:
//   تب ۰ (پیش‌فرض): ثبت سفارش جدید  -> new_request_screen.dart
//   تب ۱: سفارش‌های من (لیست + پیشنهادها) -> my_requests_screen.dart
// نکته: اگر خواستید بخش جدیدی به داشبورد مشتری اضافه کنید (مثلا "پروفایل من")
//        فقط کافیست یک آیتم به _screens و BottomNavigationBarItem اضافه کنید.
// =============================================================================

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  int _currentIndex = 0;

  final _screens = const [
    NewRequestScreen(),
    MyRequestsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box),
            label: 'ثبت سفارش',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'سفارش‌های من',
          ),
        ],
      ),
    );
  }
}
