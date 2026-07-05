import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/seller_controller.dart';
import '../../core/constants/part_categories.dart';
import '../../core/models/part_request.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_text_field.dart';

// =============================================================================
// فایل: make_offer_screen.dart
// مسئولیت: فرم ثبت پیشنهاد فروشنده روی یک سفارش مشخص - نام قطعه، برند و قیمت.
// =============================================================================

class MakeOfferScreen extends StatefulWidget {
  final PartRequest request;
  const MakeOfferScreen({super.key, required this.request});

  @override
  State<MakeOfferScreen> createState() => _MakeOfferScreenState();
}

class _MakeOfferScreenState extends State<MakeOfferScreen> {
  final _partNameController = TextEditingController();
  final _partBrandController = TextEditingController();
  final _priceController = TextEditingController();

  Future<void> _submit() async {
    final authController = context.read<AuthController>();
    final sellerController = context.read<SellerController>();
    final seller = authController.currentUser;
    if (seller == null) return;

    final price = double.tryParse(_priceController.text.trim()) ?? 0;

    final success = await sellerController.submitOffer(
      request: widget.request,
      seller: seller,
      partName: _partNameController.text.trim(),
      partBrand: _partBrandController.text.trim(),
      price: price,
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('پیشنهاد شما ثبت شد.')));
      Navigator.pop(context);
    } else if (sellerController.errorMessage != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(sellerController.errorMessage!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.request;
    return Scaffold(
      appBar: AppBar(title: const Text('ثبت پیشنهاد قیمت')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('${r.carBrand} ${r.carModel} - ${r.carYear}',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(partCategoryLabel(r.category)),
                    const SizedBox(height: 6),
                    Text(r.description, textAlign: TextAlign.right),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            AppTextField(controller: _partNameController, label: 'نام دقیق قطعه'),
            AppTextField(controller: _partBrandController, label: 'برند قطعه'),
            AppTextField(
              controller: _priceController,
              label: 'قیمت (تومان)',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            AppButton(label: 'ثبت پیشنهاد', onPressed: _submit),
          ],
        ),
      ),
    );
  }
}
