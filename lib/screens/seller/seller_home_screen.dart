import 'package:flutter/material.dart';
import 'my_offers_screen.dart';
import 'open_requests_screen.dart';

// =============================================================================
// فایل: seller_home_screen.dart
// مسئولیت: داشبورد اصلی فروشنده با دو بخش:
//   تب ۰ (پیش‌فرض): لیست سفارش‌های باز -> open_requests_screen.dart
//   تب ۱: پیشنهادهای من -> my_offers_screen.dart
// =============================================================================

class SellerHomeScreen extends StatefulWidget {
  const SellerHomeScreen({super.key});

  @override
  State<SellerHomeScreen> createState() => _SellerHomeScreenState();
}

class _SellerHomeScreenState extends State<SellerHomeScreen> {
  int _currentIndex = 0;

  final _screens = const [
    OpenRequestsScreen(),
    MyOffersScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'سفارش‌های باز'),
          BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: 'پیشنهادهای من'),
        ],
      ),
    );
  }
}
