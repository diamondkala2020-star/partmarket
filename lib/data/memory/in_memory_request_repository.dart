import '../../core/models/part_request.dart';
import '../repositories/request_repository.dart';

// =============================================================================
// فایل: in_memory_request_repository.dart
// مسئولیت: پیاده‌سازی موقت RequestRepository - همه‌ی درخواست‌ها فقط در یک
//           لیست ساده در حافظه نگهداری می‌شوند.
// نکته: این کلاس عمدا هیچ ارتباطی با UI ندارد؛ فقط داده نگه می‌دارد و
//        عملیات ساده‌ی CRUD انجام می‌دهد. منطق نمایش در controllers/ است.
// =============================================================================

class InMemoryRequestRepository implements RequestRepository {
  final List<PartRequest> _requests = [];

  @override
  Future<void> addRequest(PartRequest request) async {
    _requests.add(request);
  }

  @override
  Future<List<PartRequest>> getOpenRequests() async {
    return _requests.where((r) => r.isOpen).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<List<PartRequest>> getRequestsByCustomer(String customerId) async {
    return _requests.where((r) => r.customerId == customerId).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<PartRequest?> getRequestById(String requestId) async {
    try {
      return _requests.firstWhere((r) => r.id == requestId);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> closeRequest(String requestId, String acceptedOfferId) async {
    final request = await getRequestById(requestId);
    if (request != null) {
      request.status = RequestStatus.closed;
      request.acceptedOfferId = acceptedOfferId;
    }
  }
}
