import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../core/models/app_user.dart';
import '../core/models/part_offer.dart';
import '../core/models/part_request.dart';
import '../data/repositories/offer_repository.dart';
import '../data/repositories/request_repository.dart';

// =============================================================================
// فایل: seller_controller.dart
// مسئولیت: تمام منطق مربوط به «فروشنده» - دیدن لیست درخواست‌های باز و ثبت
//           پیشنهاد قیمت روی یک درخواست.
// =============================================================================

class SellerController extends ChangeNotifier {
  final RequestRepository _requestRepo;
  final OfferRepository _offerRepo;
  final _uuid = const Uuid();

  bool isLoading = false;
  String? errorMessage;

  SellerController(this._requestRepo, this._offerRepo);

  Future<List<PartRequest>> getOpenRequests() {
    return _requestRepo.getOpenRequests();
  }

  Future<List<PartOffer>> getMyOffers(String sellerId) {
    return _offerRepo.getOffersBySeller(sellerId);
  }

  Future<bool> submitOffer({
    required PartRequest request,
    required AppUser seller,
    required String partName,
    required String partBrand,
    required double price,
  }) async {
    errorMessage = null;
    if (partName.trim().isEmpty || price <= 0) {
      errorMessage = 'نام قطعه و قیمت معتبر را وارد کنید.';
      notifyListeners();
      return false;
    }

    isLoading = true;
    notifyListeners();

    final offer = PartOffer(
      id: _uuid.v4(),
      requestId: request.id,
      sellerId: seller.id,
      sellerStoreName: seller.storeName ?? seller.name,
      sellerPhone: seller.phone,
      sellerAddress: seller.storeAddress ?? '',
      partName: partName,
      partBrand: partBrand,
      price: price,
    );
    await _offerRepo.addOffer(offer);

    isLoading = false;
    notifyListeners();
    return true;
  }
}
