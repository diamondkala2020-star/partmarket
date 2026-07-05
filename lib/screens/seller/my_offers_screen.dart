import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/seller_controller.dart';
import '../../core/models/part_offer.dart';

// =============================================================================
// فایل: my_offers_screen.dart
// مسئولیت: نمایش لیست پیشنهادهایی که فروشنده تاکنون ثبت کرده، همراه با
//           وضعیت هرکدام (در انتظار / پذیرفته‌شده / رد شده).
// =============================================================================

class MyOffersScreen extends StatefulWidget {
  const MyOffersScreen({super.key});

  @override
  State<MyOffersScreen> createState() => _MyOffersScreenState();
}

class _MyOffersScreenState extends State<MyOffersScreen> {
  late Future<List<PartOffer>> _offersFuture;

  @override
  void initState() {
    super.initState();
    _loadOffers();
  }

  void _loadOffers() {
    final sellerId = context.read<AuthController>().currentUser!.id;
    _offersFuture = context.read<SellerController>().getMyOffers(sellerId);
  }

  String _statusLabel(OfferStatus status) {
    switch (status) {
      case OfferStatus.pending:
        return 'در انتظار مشتری';
      case OfferStatus.accepted:
        return 'پذیرفته شده ✅';
      case OfferStatus.rejected:
        return 'رد شده';
    }
  }

  Color _statusColor(OfferStatus status) {
    switch (status) {
      case OfferStatus.pending:
        return Colors.orange[100]!;
      case OfferStatus.accepted:
        return Colors.green[100]!;
      case OfferStatus.rejected:
        return Colors.grey[300]!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final priceFormat = NumberFormat('#,###');

    return Scaffold(
      appBar: AppBar(title: const Text('پیشنهادهای من')),
      body: RefreshIndicator(
        onRefresh: () async => setState(_loadOffers),
        child: FutureBuilder<List<PartOffer>>(
          future: _offersFuture,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            final offers = snapshot.data!;
            if (offers.isEmpty) {
              return ListView(
                children: const [
                  Padding(
                    padding: EdgeInsets.all(32),
                    child: Text('هنوز پیشنهادی ثبت نکرده‌اید.', textAlign: TextAlign.center),
                  ),
                ],
              );
            }
            return ListView.builder(
              itemCount: offers.length,
              itemBuilder: (context, index) {
                final offer = offers[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  child: ListTile(
                    title: Text('${offer.partName} - ${offer.partBrand}',
                        textAlign: TextAlign.right),
                    subtitle: Text('قیمت: ${priceFormat.format(offer.price)} تومان',
                        textAlign: TextAlign.right),
                    trailing: Chip(
                      label: Text(_statusLabel(offer.status)),
                      backgroundColor: _statusColor(offer.status),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
