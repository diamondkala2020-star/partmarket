import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../core/constants/business_config.dart';
import '../core/constants/part_categories.dart';
import '../core/models/part_offer.dart';
import '../core/models/part_request.dart';
import '../data/repositories/offer_repository.dart';
import '../data/repositories/request_repository.dart';

// =============================================================================
// فایل: customer_controller.dart
// مسئولیت: تمام منطق مربوط به «مشتری» - ثبت درخواست جدید، دیدن پیشنهادها،
//           و پذیرفتن یک پیشنهاد (که شامل محاسبه‌ی کمیسیون است).
//
// نکته مهم برای توسعه‌دهنده بعدی:
//   منطق "چه زمانی اطلاعات فروشنده نمایش داده شود" اینجا و در
//   screens/customer/request_offers_screen.dart مدیریت می‌شود:
//   - قبل از پذیرش پیشنهاد: نام/تلفن/آدرس فروشنده هرگز از این کنترلر خارج
//     نمی‌شود (متد getOffers فقط لیست عمومی را برمی‌گرداند).
//   - وقتی acceptOffer صدا زده می‌شود، همان لحظه معامله بسته و کمیسیون
//     محاسبه می‌شود و بعد از آن، اطلاعات فروشنده در دسترس UI قرار می‌گیرد.
// =============================================================================

class CustomerController extends ChangeNotifier {
  final RequestRepository _requestRepo;
  final OfferRepository _offerRepo;
  final _uuid = const Uuid();

  bool isLoading = false;
  String? errorMessage;

  CustomerController(this._requestRepo, this._offerRepo);

  Future<void> createRequest({
    required String customerId,
    required String carBrand,
    required String carModel,
    required int carYear,
    required PartCategory category,
    required String description,
    String? imagePath,
  }) async {
    isLoading = true;
    notifyListeners();

    final request = PartRequest(
      id: _uuid.v4(),
      customerId: customerId,
      carBrand: carBrand,
      carModel: carModel,
      carYear: carYear,
      category: category,
      description: description,
      imagePath: imagePath,
    );
    await _requestRepo.addRequest(request);

    isLoading = false;
    notifyListeners();
  }

  Future<List<PartRequest>> getMyRequests(String customerId) {
    return _requestRepo.getRequestsByCustomer(customerId);
  }

  Future<List<PartOffer>> getOffersForRequest(String requestId) {
    return _offerRepo.getOffersForRequest(requestId);
  }

  /// مبلغ کمیسیونی که با پذیرفتن این پیشنهاد کسر خواهد شد
  double commissionFor(PartOffer offer) {
    return BusinessConfig.calculateCommission(offer.price);
  }

  /// مشتری این پیشنهاد را قبول می‌کند:
  /// 1) وضعیت پیشنهاد accepted و بقیه rejected می‌شود.
  /// 2) درخواست بسته (closed) می‌شود.
  /// 3) از این لحظه به بعد، UI مجاز است اطلاعات فروشنده را نمایش دهد.
  Future<void> acceptOffer(PartOffer offer) async {
    await _offerRepo.acceptOffer(offer.id, offer.requestId);
    await _requestRepo.closeRequest(offer.requestId, offer.id);
    notifyListeners();
  }
}
