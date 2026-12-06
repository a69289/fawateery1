import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'settings_screen.dart';

/// عن التطبيق
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: backBar(context, 'عن التطبيق'),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const SizedBox(height: 12),
        const Center(child: LogoMark(size: 96)),
        const SizedBox(height: 12),
        const Center(
          child: Text('فواتيري',
              style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: AppColors.navy)),
        ),
        const Center(
            child: Text('الإصدار 1.0.0',
                style: TextStyle(color: AppColors.muted))),
        const SizedBox(height: 20),
        const AppCard(
          child: Text(
              'فواتيري تطبيق لإدارة الفواتير والاشتراكات: تابع مواعيد السداد، واحصل على تنبيهات، واطلع على تقارير مصروفاتك في مكان واحد.',
              style: TextStyle(height: 1.7)),
        ),
        const SizedBox(height: 16),
        const CreditsCard(),
      ]),
    );
  }
}
