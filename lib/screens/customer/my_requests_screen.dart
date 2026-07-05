import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/customer_controller.dart';
import '../../core/models/part_request.dart';
import '../../widgets/request_card.dart';
import 'request_offers_screen.dart';

// =============================================================================
// فایل: my_requests_screen.dart
// مسئولیت: نمایش لیست سفارش‌هایی که مشتری ثبت کرده. با زدن روی هر سفارش،
//           کاربر به صفحه‌ی پیشنهادهای آن سفارش می‌رود.
// =============================================================================

class MyRequestsScreen extends StatefulWidget {
  const MyRequestsScreen({super.key});

  @override
  State<MyRequestsScreen> createState() => _MyRequestsScreenState();
}

class _MyRequestsScreenState extends State<MyRequestsScreen> {
  late Future<List<PartRequest>> _requestsFuture;

  @override
  void initState() {
    super.initState();
    _loadRequests();
  }

  void _loadRequests() {
    final customerId = context.read<AuthController>().currentUser!.id;
    _requestsFuture = context.read<CustomerController>().getMyRequests(customerId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('سفارش‌های من')),
      body: RefreshIndicator(
        onRefresh: () async => setState(_loadRequests),
        child: FutureBuilder<List<PartRequest>>(
          future: _requestsFuture,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final requests = snapshot.data!;
            if (requests.isEmpty) {
              return ListView(
                children: const [
                  Padding(
                    padding: EdgeInsets.all(32),
                    child: Text(
                      'هنوز سفارشی ثبت نکرده‌اید. از تب «ثبت سفارش» شروع کنید.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              );
            }
            return ListView.builder(
              itemCount: requests.length,
              itemBuilder: (context, index) {
                final request = requests[index];
                return RequestCard(
                  request: request,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RequestOffersScreen(request: request),
                      ),
                    );
                    setState(_loadRequests); // بعد از برگشت، لیست را تازه کن
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
