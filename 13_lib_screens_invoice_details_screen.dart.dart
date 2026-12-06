import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// 7. تفاصيل الفاتورة
class InvoiceDetailsScreen extends StatelessWidget {
  final Invoice invoice;
  const InvoiceDetailsScreen({super.key, required this.invoice});

  Widget _row(IconData icon, String label, Widget value) => AppCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(children: [
          Icon(icon, color: AppColors.blue),
          const SizedBox(width: 10),
          Text(label,
              style: const TextStyle(
                  fontWeight: FontWeight.w700, color: AppColors.text)),
          const Spacer(),
          value,
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final paid = invoice.status == InvoiceStatus.paid;
    return Scaffold(
      appBar: backBar(context, 'تفاصيل الفاتورة'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          AppCard(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: SizedBox(
              width: double.infinity,
              child: Column(children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                      color: AppColors.yellowSoft, shape: BoxShape.circle),
                  child: Icon(invoice.icon, color: invoice.iconColor, size: 38),
                ),
                const SizedBox(height: 10),
                Text(invoice.title,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: AppColors.text)),
                const SizedBox(height: 6),
                Text(money(invoice.amount),
                    style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: AppColors.text)),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          _row(
              Icons.calendar_today,
              'تاريخ الاستحقاق',
              Text(invoice.date,
                  style: const TextStyle(color: AppColors.muted))),
          const SizedBox(height: 10),
          _row(
            Icons.verified_outlined,
            'الحالة',
            StatusChip(
              label: paid ? 'مدفوعة' : 'مستحقة',
              color: paid ? AppColors.greenDark : AppColors.red,
              soft: paid ? AppColors.greenSoft : AppColors.redSoft,
            ),
          ),
          const Spacer(),
          Row(children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.delete_outline, color: AppColors.red),
                label: const Text('حذف',
                    style: TextStyle(
                        color: AppColors.red, fontWeight: FontWeight.w800)),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: AppColors.redSoft,
                  side: const BorderSide(color: AppColors.red),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit),
                label: const Text('تعديل'),
                style: FilledButton.styleFrom(
                    backgroundColor: AppColors.blue),
              ),
            ),
          ]),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }
}
