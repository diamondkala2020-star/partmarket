import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../core/models/part_offer.dart';

// =============================================================================
// فایل: offer_card.dart
// مسئولیت: نمایش یک پیشنهاد قیمت به مشتری.
//
// ⚠️ نکته‌ی حیاتی کسب‌وکاری - لطفا قبل از تغییر این فایل بخوانید:
//   پارامتر revealSellerInfo تعیین می‌کند که آیا اطلاعات فروشنده (نام
//   فروشگاه، تلفن، آدرس) نمایش داده شود یا نه. این باید فقط بعد از پذیرفتن
//   پیشنهاد (accepted) true شود. این منطق در
//   screens/customer/request_offers_screen.dart کنترل می‌شود.
//   هدف تجاری این مخفی‌سازی: جلوگیری از اینکه مشتری مستقیم با فروشنده
//   هماهنگ کند و کارمزد پلتفرم را دور بزند.
// =============================================================================

class OfferCard extends StatelessWidget {
  final PartOffer offer;
  final bool revealSellerInfo;
  final double commission;
  final VoidCallback? onAccept;

  const OfferCard({
    super.key,
    required this.offer,
    required this.revealSellerInfo,
    required this.commission,
    this.onAccept,
  });

  @override
  Widget build(BuildContext context) {
    final priceFormat = NumberFormat('#,###');
    final isAccepted = offer.status == OfferStatus.accepted;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      color: isAccepted ? Colors.green[50] : null,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '${offer.partName} - برند: ${offer.partBrand}',
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'قیمت: ${priceFormat.format(offer.price)} تومان',
              textAlign: TextAlign.right,
            ),
            if (revealSellerInfo) ...[
              const Divider(),
              Text('فروشگاه: ${offer.sellerStoreName}', textAlign: TextAlign.right),
              Text('تلفن: ${offer.sellerPhone}', textAlign: TextAlign.right),
              Text('آدرس: ${offer.sellerAddress}', textAlign: TextAlign.right),
            ] else
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Text(
                  'اطلاعات فروشنده پس از پذیرفتن پیشنهاد نمایش داده می‌شود',
                  textAlign: TextAlign.right,
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ),
            if (onAccept != null && offer.status == OfferStatus.pending) ...[
              const SizedBox(height: 8),
              Text(
                'کمیسیون پلتفرم در صورت پذیرش: ${priceFormat.format(commission)} تومان',
                textAlign: TextAlign.right,
                style: const TextStyle(fontSize: 12, color: Colors.orange),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: onAccept,
                child: const Text('پذیرفتن این پیشنهاد'),
              ),
            ],
            if (isAccepted)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text('✅ این پیشنهاد پذیرفته شده',
                    textAlign: TextAlign.right, style: TextStyle(color: Colors.green)),
              ),
          ],
        ),
      ),
    );
  }
}
