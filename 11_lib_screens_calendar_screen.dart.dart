import 'package:flutter/material.dart';
import '../theme.dart';

/// 8. إدارة التقويم (مايو 2025)
class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});
  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  int _selected = 30;

  // May 2025 starts on Thursday. Week starts Saturday (Egypt).
  static const _offset = 5;
  static const _days = 31;
  static const _names = [
    'السبت', 'الأحد', 'الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة'
  ];

  @override
  Widget build(BuildContext context) {
    final cells = <int?>[
      for (int i = 0; i < _offset; i++) null,
      for (int d = 1; d <= _days; d++) d,
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('التقويم')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(color: AppColors.shadow, blurRadius: 12)
              ],
            ),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                IconButton(
                    onPressed: () {}, icon: const Icon(Icons.chevron_right)),
                const Text('مايو 2025',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                IconButton(
                    onPressed: () {}, icon: const Icon(Icons.chevron_left)),
              ]),
              Row(children: [
                for (final n in _names)
                  Expanded(
                    child: Center(
                      child: Text(n,
                          style: const TextStyle(
                              fontSize: 10, color: AppColors.muted)),
                    ),
                  ),
              ]),
              const SizedBox(height: 6),
              GridView.count(
                crossAxisCount: 7,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (final d in cells)
                    if (d == null)
                      const SizedBox()
                    else
                      GestureDetector(
                        onTap: () => setState(() => _selected = d),
                        child: Container(
                          margin: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: d == _selected
                                ? AppColors.green
                                : Colors.transparent,
                          ),
                          alignment: Alignment.center,
                          child: Text('$d',
                              style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: d == _selected
                                      ? Colors.white
                                      : AppColors.text)),
                        ),
                      ),
                ],
              ),
            ]),
          ),
          const SizedBox(height: 16),
          if (_selected == 30)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                  color: AppColors.redSoft,
                  borderRadius: BorderRadius.circular(16)),
              child: Row(children: [
                const Icon(Icons.notifications_active,
                    color: AppColors.red, size: 26),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('فاتورة الكهرباء',
                            style: TextStyle(
                                fontWeight: FontWeight.w900,
                                color: AppColors.red)),
                        SizedBox(height: 4),
                        Text('بعد 3 أيام',
                            style: TextStyle(color: AppColors.red)),
                      ]),
                ),
              ]),
            )
          else
            const Text('لا توجد فواتير في هذا اليوم',
                style: TextStyle(color: AppColors.muted)),
        ]),
      ),
    );
  }
}
