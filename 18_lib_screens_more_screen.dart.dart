import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'invoices_screen.dart';
import 'notifications_screen.dart';
import 'settings_screen.dart';
import 'subscriptions_screen.dart';

/// "المزيد" tab: entry points to the remaining screens.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  Widget _item(BuildContext context, IconData icon, String label, Widget page) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: AppCard(
          onTap: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => page)),
          child: Row(children: [
            Icon(icon, color: AppColors.blue),
            const SizedBox(width: 12),
            Text(label,
                style: const TextStyle(fontWeight: FontWeight.w800)),
            const Spacer(),
            const Icon(Icons.chevron_left, color: AppColors.muted),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المزيد')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _item(context, Icons.receipt_long, 'الفواتير', const InvoicesScreen()),
        _item(context, Icons.subscriptions, 'الاشتراكات',
            const SubscriptionsScreen()),
        _item(context, Icons.notifications_none, 'الإشعارات',
            const NotificationsScreen()),
        _item(context, Icons.settings_outlined, 'الإعدادات',
            const SettingsScreen()),
      ]),
    );
  }
}
