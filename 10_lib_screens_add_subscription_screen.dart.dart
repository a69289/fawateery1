import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// إضافة اشتراك جديد
class AddSubscriptionScreen extends StatefulWidget {
  const AddSubscriptionScreen({super.key});
  @override
  State<AddSubscriptionScreen> createState() => _AddSubscriptionScreenState();
}

class _AddSubscriptionScreenState extends State<AddSubscriptionScreen> {
  final _name = TextEditingController();
  final _price = TextEditingController();
  bool _monthly = true;

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) return;
    Navigator.of(context).pop(Subscription(
        name,
        _monthly ? 'اشتراك شهري' : 'اشتراك سنوي',
        double.tryParse(_price.text) ?? 0,
        Icons.subscriptions,
        AppColors.blue));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: backBar(context, 'إضافة اشتراك'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
              controller: _name,
              decoration: const InputDecoration(hintText: 'اسم الخدمة')),
          const SizedBox(height: 12),
          TextField(
              controller: _price,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(hintText: 'السعر', suffixText: 'ج.م')),
          const SizedBox(height: 12),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: true, label: Text('شهري')),
              ButtonSegment(value: false, label: Text('سنوي')),
            ],
            selected: {_monthly},
            onSelectionChanged: (v) => setState(() => _monthly = v.first),
          ),
          const Spacer(),
          FilledButton(onPressed: _save, child: const Text('حفظ الاشتراك')),
        ]),
      ),
    );
  }
}
