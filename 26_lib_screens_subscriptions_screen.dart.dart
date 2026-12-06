import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'add_subscription_screen.dart';

/// 10. إدارة الاشتراكات
class SubscriptionsScreen extends StatefulWidget {
  const SubscriptionsScreen({super.key});
  @override
  State<SubscriptionsScreen> createState() => _SubscriptionsScreenState();
}

class _SubscriptionsScreenState extends State<SubscriptionsScreen> {
  final _subs = SampleData.subscriptions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: backBar(context, 'الاشتراكات'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            Expanded(
              child: ListView.separated(
                itemCount: _subs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) {
                  final s = _subs[i];
                  return AppCard(
                    child: Row(children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                            color: s.color,
                            borderRadius: BorderRadius.circular(12)),
                        child: Icon(s.icon, color: Colors.white),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(s.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w900)),
                              const SizedBox(height: 2),
                              Text(s.period,
                                  style: const TextStyle(
                                      fontSize: 12, color: AppColors.muted)),
                              Text(money(s.price),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700)),
                            ]),
                      ),
                      Switch(
                        value: s.enabled,
                        thumbColor: const WidgetStatePropertyAll(Colors.white),
                        activeTrackColor: AppColors.green,
                        onChanged: (v) => setState(() => s.enabled = v),
                      ),
                    ]),
                  );
                },
              ),
            ),
            FilledButton.icon(
              onPressed: () async {
                final sub = await Navigator.of(context).push<Subscription>(
                    MaterialPageRoute(
                        builder: (_) => const AddSubscriptionScreen()));
                if (sub != null) setState(() => _subs.add(sub));
              },
              icon: const Icon(Icons.add),
              label: const Text('إضافة اشتراك جديد'),
              style: FilledButton.styleFrom(backgroundColor: AppColors.navy),
            ),
          ]),
        ),
      ),
    );
  }
}
