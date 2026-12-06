import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'about_screen.dart';
import 'language_currency_screen.dart';
import 'login_screen.dart';
import 'profile_edit_screen.dart';

/// 12. الإعدادات والملف الشخصي
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget _row(IconData icon, String label, VoidCallback onTap) => Column(children: [
        ListTile(
          leading: Icon(icon, color: AppColors.muted),
          title: Text(label,
              style: const TextStyle(fontWeight: FontWeight.w700)),
          trailing: const Icon(Icons.chevron_left, color: AppColors.muted),
          onTap: onTap,
        ),
        const Divider(height: 1, color: AppColors.border),
      ]);

  void go(BuildContext c, Widget w) =>
      Navigator.of(c).push(MaterialPageRoute(builder: (_) => w));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: backBar(context, 'الإعدادات'),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Center(
          child: Column(children: [
            CircleAvatar(
                radius: 38,
                backgroundColor: AppColors.blueLight,
                child: Icon(Icons.person, size: 44, color: AppColors.navy)),
            SizedBox(height: 10),
            Text(SampleData.userName,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
            Text(SampleData.userEmail,
                style: TextStyle(color: AppColors.muted)),
          ]),
        ),
        const SizedBox(height: 8),
        Center(
          child: TextButton.icon(
            onPressed: () => go(context, const ProfileEditScreen()),
            icon: const Icon(Icons.edit, size: 18, color: AppColors.green),
            label: const Text('تعديل الملف الشخصي',
                style: TextStyle(color: AppColors.green)),
          ),
        ),
        const SizedBox(height: 18),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            _row(Icons.language, 'اللغة والعملة', () => go(context, const LanguageCurrencyScreen())),
            _row(Icons.dark_mode_outlined, 'الوضع الداكن', () {}),
            _row(Icons.notifications_none, 'إشعارات التطبيق', () {}),
            _row(Icons.cloud_upload_outlined, 'النسخ الاحتياطي', () {}),
            _row(Icons.info_outline, 'عن التطبيق', () => go(context, const AboutScreen())),
          ]),
        ),
        const SizedBox(height: 18),
        const CreditsCard(),
        const SizedBox(height: 18),
        OutlinedButton.icon(
          onPressed: () => Navigator.of(context, rootNavigator: true)
              .pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (r) => false),
          icon: const Icon(Icons.logout, color: AppColors.red),
          label: const Text('تسجيل الخروج',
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
      ]),
    );
  }
}

class CreditsCard extends StatelessWidget {
  const CreditsCard({super.key});
  @override
  Widget build(BuildContext context) {
    return const AppCard(
      child: SizedBox(
        width: double.infinity,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('إعداد: أحمد محمد عبد المحسن، أحمد عماد فتحي العاصي',
              style: TextStyle(
                  fontWeight: FontWeight.w800,
                  height: 1.6,
                  color: AppColors.text)),
          SizedBox(height: 8),
          Text('تحت إشراف: د/سماء حجازي، م.م/إسلام قنديل',
              style: TextStyle(
                  fontWeight: FontWeight.w800,
                  height: 1.6,
                  color: AppColors.navy)),
        ]),
      ),
    );
  }
}
