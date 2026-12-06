import 'package:flutter/material.dart';
import 'theme.dart';

enum InvoiceStatus { paid, due }

class Invoice {
  final String title;
  final IconData icon;
  final Color iconColor;
  final double amount;
  final String date;
  final InvoiceStatus status;
  final String note;
  const Invoice(this.title, this.icon, this.iconColor, this.amount, this.date,
      this.status,
      [this.note = '']);
}

class Subscription {
  final String name;
  final String period;
  final double price;
  final IconData icon;
  final Color color;
  bool enabled;
  Subscription(this.name, this.period, this.price, this.icon, this.color,
      {this.enabled = true});
}

class NotificationItem {
  final String title;
  final String body;
  final String date;
  final Color color;
  final Color soft;
  final IconData icon;
  const NotificationItem(
      this.title, this.body, this.date, this.color, this.soft, this.icon);
}

class SampleData {
  static const invoices = <Invoice>[
    Invoice('فاتورة الكهرباء', Icons.bolt, AppColors.yellow, 1200,
        '30 مايو 2025', InvoiceStatus.due),
    Invoice('فاتورة المياه', Icons.water_drop, AppColors.blue, 405,
        '28 مايو 2025', InvoiceStatus.paid),
    Invoice('فاتورة الإنترنت', Icons.wifi, AppColors.blue, 250, '25 مايو 2025',
        InvoiceStatus.paid),
    Invoice('شحن رصيد الموبايل', Icons.smartphone, AppColors.blue, 200,
        '20 مايو 2025', InvoiceStatus.paid),
  ];

  static final subscriptions = <Subscription>[
    Subscription('Netflix', 'اشتراك شهري', 120, Icons.movie, Colors.black),
    Subscription('YouTube Premium', 'اشتراك شهري', 120, Icons.play_arrow,
        const Color(0xFFFF0000)),
    Subscription('Spotify', 'اشتراك شهري', 60, Icons.music_note,
        const Color(0xFF1DB954)),
  ];

  static const notifications = <NotificationItem>[
    NotificationItem('فاتورة الكهرباء', 'مستحقة خلال 3 أيام\n30 مايو 2025',
        '', AppColors.red, AppColors.redSoft, Icons.priority_high),
    NotificationItem('تم دفع فاتورة المياه بنجاح', '28 مايو 2025', '',
        AppColors.green, AppColors.greenSoft, Icons.check),
    NotificationItem('تذكير: اشتراك Netflix', 'سيتم تجديده قريباً\n1 يونيو 2025',
        '', AppColors.blue, AppColors.blueLight, Icons.info_outline),
  ];

  static const userName = 'أحمد محمد';
  static const userEmail = 'ahmed@example.com';
  static const totalExpenses = 2850.0;
  static const paidTotal = 1450.0;
  static const dueTotal = 1400.0;
  static const monthlyBars = <double>[0.45, 0.55, 0.5, 0.65, 0.6, 0.72, 0.95];
  static const months = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', 'يوليو'
  ];
}

String money(double v) {
  final s = v.toStringAsFixed(0);
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return '$buf ج.م';
}
