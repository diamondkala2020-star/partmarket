import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/seller_controller.dart';
import '../../core/models/part_request.dart';
import '../../widgets/request_card.dart';
import 'make_offer_screen.dart';

// =============================================================================
// فایل: open_requests_screen.dart
// مسئولیت: نمایش لیست تمام سفارش‌های باز (از همه‌ی مشتریان) که فروشنده
//           می‌تواند روی آن‌ها پیشنهاد قیمت ثبت کند.
// نکته: در نسخه‌ی بعدی می‌توان اینجا فیلتر بر اساس برند/دسته‌بندی قطعه
//        اضافه کرد تا فروشنده فقط تخصص خودش را ببیند.
// =============================================================================

class OpenRequestsScreen extends StatefulWidget {
  const OpenRequestsScreen({super.key});

  @override
  State<OpenRequestsScreen> createState() => _OpenRequestsScreenState();
}

class _OpenRequestsScreenState extends State<OpenRequestsScreen> {
  late Future<List<PartRequest>> _requestsFuture;

  @override
  void initState() {
    super.initState();
    _loadRequests();
  }

  void _loadRequests() {
    _requestsFuture = context.read<SellerController>().getOpenRequests();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('سفارش‌های باز مشتریان')),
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
                    child: Text('در حال حاضر سفارش بازی وجود ندارد.',
                        textAlign: TextAlign.center),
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
                      MaterialPageRoute(builder: (_) => MakeOfferScreen(request: request)),
                    );
                    setState(_loadRequests);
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
