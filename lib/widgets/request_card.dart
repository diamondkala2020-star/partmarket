import 'package:flutter/material.dart';
import '../core/constants/part_categories.dart';
import '../core/models/part_request.dart';

// =============================================================================
// فایل: request_card.dart
// مسئولیت: نمایش خلاصه‌ی یک درخواست در لیست‌ها (هم در داشبورد مشتری،
//           هم در داشبورد فروشنده استفاده می‌شود تا ظاهر یکسان باشد).
// =============================================================================

class RequestCard extends StatelessWidget {
  final PartRequest request;
  final VoidCallback onTap;

  const RequestCard({super.key, required this.request, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ListTile(
        onTap: onTap,
        title: Text(
          '${request.carBrand} ${request.carModel} - ${request.carYear}',
          textAlign: TextAlign.right,
        ),
        subtitle: Text(
          '${partCategoryLabel(request.category)}\n${request.description}',
          textAlign: TextAlign.right,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Chip(
          label: Text(request.isOpen ? 'باز' : 'بسته شده'),
          backgroundColor: request.isOpen ? Colors.green[100] : Colors.grey[300],
        ),
        isThreeLine: true,
      ),
    );
  }
}
