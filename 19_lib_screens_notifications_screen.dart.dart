import 'package:flutter/material.dart';
import '../models.dart';
import '../widgets/common.dart';

/// 11. مركز الإشعارات
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const items = SampleData.notifications;
    return Scaffold(
      appBar: backBar(context, 'الإشعارات'),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) {
          final n = items[i];
          return AppCard(
            color: n.soft,
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: 28,
                height: 28,
                decoration:
                    BoxDecoration(color: n.color, shape: BoxShape.circle),
                child: Icon(n.icon, color: Colors.white, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(n.title,
                          style: const TextStyle(fontWeight: FontWeight.w900)),
                      const SizedBox(height: 4),
                      Text(n.body,
                          style: const TextStyle(
                              fontSize: 12, height: 1.5)),
                    ]),
              ),
            ]),
          );
        },
      ),
    );
  }
}
