import 'package:flutter/material.dart';
import '../theme.dart';
import 'login_screen.dart';

/// 2. شاشة الترحيب
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _pages = [
    (Icons.calendar_month, 'لا تنسى أي فاتورة بعد الآن',
        'تابع مواعيد السداد واحصل على تنبيهات في الوقت المناسب'),
    (Icons.bar_chart, 'تقارير مفصلة لمصروفاتك',
        'اعرف أين تذهب أموالك وتحكم في ميزانيتك كل شهر'),
    (Icons.subscriptions, 'إدارة اشتراكاتك',
        'راجع اشتراكاتك الشهرية وألغِ ما لا تحتاجه'),
  ];

  void _next() {
    if (_page < _pages.length - 1) {
      _controller.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    } else {
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const LoginScreen()));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: _pages.length,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (_, i) {
                final p = _pages[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 220,
                          height: 220,
                          decoration: const BoxDecoration(
                              color: AppColors.blueLight,
                              shape: BoxShape.circle),
                          child: Icon(p.$1, size: 110, color: AppColors.blue),
                        ),
                        const SizedBox(height: 36),
                        Text(p.$2,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                                color: AppColors.text)),
                        const SizedBox(height: 12),
                        Text(p.$3,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                fontSize: 15,
                                height: 1.6,
                                color: AppColors.muted)),
                      ]),
                );
              },
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            for (int i = 0; i < _pages.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.all(4),
                width: i == _page ? 22 : 8,
                height: 8,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: i == _page ? AppColors.green : AppColors.border),
              ),
          ]),
          Padding(
            padding: const EdgeInsets.fromLTRB(32, 24, 32, 32),
            child: FilledButton(
              onPressed: _next,
              child: Text(_page == _pages.length - 1 ? 'ابدأ' : 'التالي'),
            ),
          ),
        ]),
      ),
    );
  }
}
