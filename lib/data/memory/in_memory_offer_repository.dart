import '../../core/models/part_offer.dart';
import '../repositories/offer_repository.dart';

// =============================================================================
// فایل: in_memory_offer_repository.dart
// مسئولیت: پیاده‌سازی موقت OfferRepository - همه‌ی پیشنهادها فقط در یک لیست
//           ساده در حافظه نگهداری می‌شوند.
// =============================================================================

class InMemoryOfferRepository implements OfferRepository {
  final List<PartOffer> _offers = [];

  @override
  Future<void> addOffer(PartOffer offer) async {
    _offers.add(offer);
  }

  @override
  Future<List<PartOffer>> getOffersForRequest(String requestId) async {
    return _offers.where((o) => o.requestId == requestId).toList()
      ..sort((a, b) => a.price.compareTo(b.price)); // ارزان‌ترین اول نمایش داده شود
  }

  @override
  Future<List<PartOffer>> getOffersBySeller(String sellerId) async {
    return _offers.where((o) => o.sellerId == sellerId).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<PartOffer?> getOfferById(String offerId) async {
    try {
      return _offers.firstWhere((o) => o.id == offerId);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> acceptOffer(String offerId, String requestId) async {
    for (final offer in _offers.where((o) => o.requestId == requestId)) {
      offer.status =
          offer.id == offerId ? OfferStatus.accepted : OfferStatus.rejected;
    }
  }
}
