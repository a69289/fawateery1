import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// 5. إضافة فاتورة
class AddInvoiceScreen extends StatefulWidget {
  const AddInvoiceScreen({super.key});
  @override
  State<AddInvoiceScreen> createState() => _AddInvoiceScreenState();
}

class _AddInvoiceScreenState extends State<AddInvoiceScreen> {
  int _selected = 0;

  static const _types = [
    (Icons.wifi, 'إنترنت', AppColors.blue, AppColors.blueLight),
    (Icons.water_drop, 'مياه', AppColors.blue, AppColors.blueLight),
    (Icons.bolt, 'كهرباء', AppColors.yellow, AppColors.yellowSoft),
    (Icons.smartphone, 'موبايل', AppColors.greenDark, AppColors.greenSoft),
    (Icons.local_fire_department, 'غاز', AppColors.red, AppColors.redSoft),
    (Icons.more_horiz, 'أخرى', AppColors.greenDark, AppColors.greenSoft),
  ];

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 6),
        child: Text(t,
            style: const TextStyle(
                fontWeight: FontWeight.w800, color: AppColors.text)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: backBar(context, 'إضافة فاتورة'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GridView.count(
                        crossAxisCount: 3,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 1.15,
                        children: [
                          for (int i = 0; i < _types.length; i++)
                            GestureDetector(
                              onTap: () => setState(() => _selected = i),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                      color: _selected == i
                                          ? AppColors.green
                                          : AppColors.border,
                                      width: _selected == i ? 2 : 1),
                                ),
                                child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(
                                            color: _types[i].$4,
                                            shape: BoxShape.circle),
                                        child: Icon(_types[i].$1,
                                            color: _types[i].$3),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(_types[i].$2,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w700)),
                                    ]),
                              ),
                            ),
                        ],
                      ),
                      _label('المبلغ'),
                      const TextField(
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            hintText: '500', suffixText: 'ج.م'),
                      ),
                      _label('تاريخ الاستحقاق'),
                      const TextField(
                        decoration: InputDecoration(
                            hintText: '2025/05/30',
                            suffixIcon: Icon(Icons.calendar_today_outlined)),
                      ),
                      _label('ملاحظات (اختياري)'),
                      const TextField(
                        maxLines: 2,
                        decoration:
                            InputDecoration(hintText: 'مثل: فاتورة المنزل الرئيسي'),
                      ),
                    ]),
              ),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('حفظ الفاتورة'),
            ),
          ]),
        ),
      ),
    );
  }
}
