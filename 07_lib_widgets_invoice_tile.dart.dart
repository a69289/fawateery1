import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import 'common.dart';

class InvoiceTile extends StatelessWidget {
  final Invoice invoice;
  final VoidCallback? onTap;
  const InvoiceTile({super.key, required this.invoice, this.onTap});

  @override
  Widget build(BuildContext context) {
    final paid = invoice.status == InvoiceStatus.paid;
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
              color: invoice.iconColor == AppColors.yellow
                  ? AppColors.yellowSoft
                  : AppColors.blueLight,
              borderRadius: BorderRadius.circular(12)),
          child: Icon(invoice.icon, color: invoice.iconColor),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(invoice.title,
                style: const TextStyle(
                    fontWeight: FontWeight.w800, color: AppColors.text)),
            const SizedBox(height: 4),
            Text(invoice.date,
                style: const TextStyle(color: AppColors.muted, fontSize: 12)),
          ]),
        ),
        StatusChip(
          label: paid ? 'مدفوعة' : 'مستحقة',
          color: paid ? AppColors.greenDark : AppColors.red,
          soft: paid ? AppColors.greenSoft : AppColors.redSoft,
        ),
      ]),
    );
  }
}
