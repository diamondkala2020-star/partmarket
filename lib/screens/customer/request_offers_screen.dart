import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/customer_controller.dart';
import '../../core/models/part_offer.dart';
import '../../core/models/part_request.dart';
import '../../widgets/offer_card.dart';

// =============================================================================
// فایل: request_offers_screen.dart
// مسئولیت: نمایش تمام پیشنهادهایی که فروشندگان روی یک سفارش خاص داده‌اند
//           و امکان پذیرفتن یکی از آن‌ها توسط مشتری.
//
// ⚠️ منطق کسب‌وکاری مهم اینجا:
//   - قبل از پذیرش: هیچ پیشنهادی اطلاعات فروشنده (نام/تلفن/آدرس) را نشان نمی‌دهد.
//   - بعد از پذیرش یک پیشنهاد: فقط همان پیشنهاد پذیرفته‌شده اطلاعات فروشنده
//     را نشان می‌دهد؛ بقیه‌ی پیشنهادها rejected می‌شوند و دیگر قابل انتخاب
//     نیستند (چون درخواست بسته شده است).
// =============================================================================

class RequestOffersScreen extends StatefulWidget {
  final PartRequest request;
  const RequestOffersScreen({super.key, required this.request});

  @override
  State<RequestOffersScreen> createState() => _RequestOffersScreenState();
}

class _RequestOffersScreenState extends State<RequestOffersScreen> {
  late Future<List<PartOffer>> _offersFuture;

  @override
  void initState() {
    super.initState();
    _loadOffers();
  }

  void _loadOffers() {
    _offersFuture =
        context.read<CustomerController>().getOffersForRequest(widget.request.id);
  }

  Future<void> _acceptOffer(PartOffer offer) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تایید پذیرش پیشنهاد'),
        content: Text(
          'با پذیرفتن این پیشنهاد، کمیسیون پلتفرم کسر و اطلاعات فروشنده '
          'برای شما نمایش داده می‌شود. آیا مطمئن هستید؟',
          textAlign: TextAlign.right,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('انصراف')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('تایید')),
        ],
      ),
    );

    if (confirmed == true) {
      await context.read<CustomerController>().acceptOffer(offer);
      setState(_loadOffers);
    }
  }

  @override
  Widget build(BuildContext context) {
    final customerController = context.read<CustomerController>();

    return Scaffold(
      appBar: AppBar(
        title: Text('${widget.request.carBrand} ${widget.request.carModel} - پیشنهادها'),
      ),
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
                    child: Text(
                      'هنوز هیچ فروشنده‌ای برای این سفارش پیشنهاد ثبت نکرده است.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              );
            }
            final requestIsClosed = widget.request.status == RequestStatus.closed;
            return ListView.builder(
              itemCount: offers.length,
              itemBuilder: (context, index) {
                final offer = offers[index];
                return OfferCard(
                  offer: offer,
                  revealSellerInfo: offer.status == OfferStatus.accepted,
                  commission: customerController.commissionFor(offer),
                  onAccept: requestIsClosed ? null : () => _acceptOffer(offer),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
