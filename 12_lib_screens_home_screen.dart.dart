import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'add_invoice_screen.dart';
import 'invoice_details_screen.dart';
import 'invoices_screen.dart';
import 'notifications_screen.dart';

/// 4. الشاشة الرئيسية
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _summary(String label, double v, IconData icon, Color c, Color soft) =>
      Expanded(
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
              color: soft, borderRadius: BorderRadius.circular(16)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(icon, color: c, size: 18),
              const SizedBox(width: 6),
              Text(label,
                  style: TextStyle(color: c, fontWeight: FontWeight.w800)),
            ]),
            const SizedBox(height: 8),
            Text(money(v),
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: AppColors.text)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final next = SampleData.invoices.first;
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.green,
        foregroundColor: Colors.white,
        onPressed: () => Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const AddInvoiceScreen())),
        child: const Icon(Icons.add),
      ),
      body: ListView(padding: EdgeInsets.zero, children: [
        Container(
          decoration: const BoxDecoration(
            gradient: AppTheme.headerGradient,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
          ),
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: SafeArea(
            bottom: false,
            child: Column(children: [
              const SizedBox(height: 8),
              Row(children: [
                const CircleAvatar(
                    radius: 22,
                    backgroundColor: AppColors.blueLight,
                    child: Icon(Icons.person, color: AppColors.navy)),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const NotificationsScreen())),
                  icon: const Icon(Icons.notifications_none,
                      color: Colors.white, size: 28),
                ),
              ]),
              const SizedBox(height: 4),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('مرحباً أحمد 👋',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w900)),
                      SizedBox(height: 4),
                      Text('إليك ملخص مصروفاتك هذا الشهر',
                          style: TextStyle(color: Color(0xCCFFFFFF))),
                    ]),
              ),
            ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: AppTheme.greenGradient,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(children: [
                const Icon(Icons.account_balance_wallet,
                    color: Colors.white, size: 40),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('إجمالي المصروفات',
                            style: TextStyle(color: Colors.white)),
                        Text(money(SampleData.totalExpenses),
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.w900)),
                      ]),
                ),
              ]),
            ),
            const SizedBox(height: 12),
            Row(children: [
              _summary('مدفوعة', SampleData.paidTotal, Icons.check_circle,
                  AppColors.greenDark, AppColors.greenSoft),
              const SizedBox(width: 12),
              _summary('مستحقة', SampleData.dueTotal, Icons.error,
                  AppColors.red, AppColors.redSoft),
            ]),
            const SizedBox(height: 20),
            Row(children: [
              const Icon(Icons.access_time_filled,
                  color: AppColors.yellow, size: 20),
              const SizedBox(width: 6),
              const Text('أقرب الفواتير',
                  style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      color: AppColors.text)),
              const Spacer(),
              TextButton(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const InvoicesScreen())),
                child: const Text('عرض الكل',
                    style: TextStyle(color: AppColors.green)),
              ),
            ]),
            AppCard(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => InvoiceDetailsScreen(invoice: next))),
              child: Row(children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                      color: AppColors.yellowSoft,
                      borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.bolt, color: AppColors.yellow),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('فاتورة الكهرباء',
                            style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: AppColors.text)),
                        SizedBox(height: 4),
                        Text('بعد 3 أيام',
                            style: TextStyle(
                                color: AppColors.muted, fontSize: 12)),
                      ]),
                ),
                const Icon(Icons.chevron_left, color: AppColors.muted),
              ]),
            ),
          ]),
        ),
      ]),
    );
  }
}
