import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'main_shell.dart';

/// 3. تسجيل الدخول
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _login = true;

  void _enter() => Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainShell()));

  Widget _tab(String label, bool active, VoidCallback onTap) => Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 11),
            decoration: BoxDecoration(
              color: active ? AppColors.green : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Text(label,
                style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: active ? Colors.white : AppColors.text)),
          ),
        ),
      );

  Widget _social(IconData icon, String label) => Expanded(
        child: OutlinedButton.icon(
          onPressed: _enter,
          icon: Icon(icon, color: AppColors.text),
          label: Text(label, style: const TextStyle(color: AppColors.text)),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(48),
            side: const BorderSide(color: AppColors.border),
            backgroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(children: [
            const SizedBox(height: 16),
            const LogoMark(size: 84),
            const SizedBox(height: 10),
            const Text('فواتيري',
                style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: AppColors.navy)),
            const Text('Fawateery',
                style: TextStyle(
                    color: AppColors.green, fontWeight: FontWeight.w800)),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                  color: AppColors.bg, borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                _tab('تسجيل دخول', _login, () => setState(() => _login = true)),
                _tab('إنشاء حساب', !_login,
                    () => setState(() => _login = false)),
              ]),
            ),
            const SizedBox(height: 20),
            const TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                  hintText: 'البريد الإلكتروني',
                  prefixIcon: Icon(Icons.mail_outline)),
            ),
            const SizedBox(height: 12),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                  hintText: 'كلمة المرور',
                  prefixIcon: Icon(Icons.lock_outline)),
            ),
            const SizedBox(height: 20),
            FilledButton(
                onPressed: _enter, child: Text(_login ? 'دخول' : 'إنشاء حساب')),
            const SizedBox(height: 16),
            const Text('أو', style: TextStyle(color: AppColors.muted)),
            const SizedBox(height: 16),
            Row(children: [
              _social(Icons.g_mobiledata, 'Google'),
              const SizedBox(width: 12),
              _social(Icons.apple, 'Apple'),
            ]),
            const SizedBox(height: 24),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(_login ? 'ليس لديك حساب؟ ' : 'لديك حساب بالفعل؟ ',
                  style: const TextStyle(color: AppColors.muted)),
              GestureDetector(
                onTap: () => setState(() => _login = !_login),
                child: Text(_login ? 'سجل الآن' : 'سجل الدخول',
                    style: const TextStyle(
                        color: AppColors.green, fontWeight: FontWeight.w800)),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}
