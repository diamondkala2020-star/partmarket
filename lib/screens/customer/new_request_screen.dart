import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/customer_controller.dart';
import '../../core/constants/part_categories.dart';
import '../../data/sample/car_catalog.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_text_field.dart';

// =============================================================================
// فایل: new_request_screen.dart
// مسئولیت: فرم اصلی صفحه‌ی مشتری - انتخاب برند/مدل/سال خودرو، دسته‌بندی
//           قطعه، توضیح متنی، و آپلود اختیاری عکس قطعه.
//
// نکته برای توسعه‌دهنده بعدی:
//   اگر خواستید یک فیلد جدید به فرم اضافه کنید (مثلا "شماره VIN")،
//   1) فیلد را در core/models/part_request.dart اضافه کنید.
//   2) اینجا یک AppTextField یا ورودی مناسب اضافه کنید.
//   3) در متد _submit، مقدار را به createRequest پاس بدهید.
// =============================================================================

class NewRequestScreen extends StatefulWidget {
  const NewRequestScreen({super.key});

  @override
  State<NewRequestScreen> createState() => _NewRequestScreenState();
}

class _NewRequestScreenState extends State<NewRequestScreen> {
  String? _selectedBrand;
  String? _selectedModel;
  int? _selectedYear;
  PartCategory _selectedCategory = PartCategory.engine;
  final _descriptionController = TextEditingController();
  File? _pickedImage;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (file != null) {
      setState(() => _pickedImage = File(file.path));
    }
  }

  Future<void> _submit() async {
    final authController = context.read<AuthController>();
    final customerController = context.read<CustomerController>();
    final currentUser = authController.currentUser;

    if (currentUser == null) return; // در عمل هرگز نباید رخ دهد چون کاربر لاگین است

    if (_selectedBrand == null || _selectedModel == null || _selectedYear == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لطفا برند، مدل و سال ساخت را انتخاب کنید.')),
      );
      return;
    }
    if (_descriptionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لطفا توضیح قطعه مورد نیاز را بنویسید.')),
      );
      return;
    }

    await customerController.createRequest(
      customerId: currentUser.id,
      carBrand: _selectedBrand!,
      carModel: _selectedModel!,
      carYear: _selectedYear!,
      category: _selectedCategory,
      description: _descriptionController.text.trim(),
      imagePath: _pickedImage?.path,
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('درخواست شما ثبت شد. منتظر پیشنهاد فروشندگان بمانید.')),
    );

    setState(() {
      _selectedBrand = null;
      _selectedModel = null;
      _selectedYear = null;
      _descriptionController.clear();
      _pickedImage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final models = _selectedBrand == null ? <String>[] : CarCatalog.modelsForBrand(_selectedBrand!);

    return Scaffold(
      appBar: AppBar(title: const Text('ثبت سفارش قطعه جدید')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text('مشخصات خودرو', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _selectedBrand,
              decoration: const InputDecoration(labelText: 'برند خودرو', border: OutlineInputBorder()),
              items: CarCatalog.allBrands
                  .map((b) => DropdownMenuItem(value: b, child: Text(b)))
                  .toList(),
              onChanged: (value) => setState(() {
                _selectedBrand = value;
                _selectedModel = null; // با تغییر برند، مدل قبلی پاک می‌شود
              }),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _selectedModel,
              decoration: const InputDecoration(labelText: 'مدل (کلاس) خودرو', border: OutlineInputBorder()),
              items: models.map((m) => DropdownMenuItem(value: m, child: Text(m))).toList(),
              onChanged: (value) => setState(() => _selectedModel = value),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              value: _selectedYear,
              decoration: const InputDecoration(labelText: 'سال ساخت', border: OutlineInputBorder()),
              items: CarCatalog.availableYears
                  .map((y) => DropdownMenuItem(value: y, child: Text(y.toString())))
                  .toList(),
              onChanged: (value) => setState(() => _selectedYear = value),
            ),
            const SizedBox(height: 20),
            const Text('نوع قطعه', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...PartCategory.values.map(
              (category) => RadioListTile<PartCategory>(
                title: Text(partCategoryLabel(category)),
                value: category,
                groupValue: _selectedCategory,
                onChanged: (value) => setState(() => _selectedCategory = value!),
              ),
            ),
            const SizedBox(height: 12),
            AppTextField(
              controller: _descriptionController,
              label: 'توضیح قطعه مورد نیاز (هرچه دقیق‌تر بهتر)',
              maxLines: 4,
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.camera_alt),
              label: Text(_pickedImage == null ? 'افزودن عکس قطعه (اختیاری)' : 'عکس انتخاب شد ✓'),
            ),
            if (_pickedImage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Image.file(_pickedImage!, height: 120),
              ),
            const SizedBox(height: 24),
            AppButton(label: 'ثبت سفارش', onPressed: _submit),
          ],
        ),
      ),
    );
  }
}
