###FILE: README.md
# فواتيري (Fawateery)

Flutter app (Dart, Material 3, Arabic RTL) built from the 12-screen design board, plus extra screens.

## Run
1. Install Flutter (stable): https://docs.flutter.dev/get-started/install
2. In this folder: `flutter pub get`
3. `flutter run` (phone/emulator) or `flutter run -d chrome`

If `flutter run` complains about missing platform folders: `flutter create .` (keeps lib/ as is).

## Structure
- lib/theme.dart: colors sampled from the design, theme
- lib/models.dart: models and sample data
- lib/screens/: one file per screen
- lib/widgets/: shared widgets

## Screens
Splash, onboarding, login/sign up, home, add invoice, invoices list, invoice details, calendar, reports, subscriptions, notifications, settings. Extra: search, add subscription, edit profile, language and currency, about, "more" tab.

###FILE: lib/screens/about_screen.dart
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

###FILE: lib/screens/add_invoice_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// 5. إضافة فاتورة
class AddInvoiceScreen extends StatefulWidget {
  const AddInvoiceScreen({super.key});
  @override
  State<AddInvoiceScreen> createState() => _AddInvoiceScreenState();
}

class _AddInvoiceScreenState extends State<AddInvoiceScreen> {
  int _selected = 0;

  static const _types = [
    (Icons.wifi, 'إنترنت', AppColors.blue, AppColors.blueLight),
    (Icons.water_drop, 'مياه', AppColors.blue, AppColors.blueLight),
    (Icons.bolt, 'كهرباء', AppColors.yellow, AppColors.yellowSoft),
    (Icons.smartphone, 'موبايل', AppColors.greenDark, AppColors.greenSoft),
    (Icons.local_fire_department, 'غاز', AppColors.red, AppColors.redSoft),
    (Icons.more_horiz, 'أخرى', AppColors.greenDark, AppColors.greenSoft),
  ];

  Widget _label(String t) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 6),
        child: Text(t,
            style: const TextStyle(
                fontWeight: FontWeight.w800, color: AppColors.text)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: backBar(context, 'إضافة فاتورة'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GridView.count(
                        crossAxisCount: 3,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 1.15,
                        children: [
                          for (int i = 0; i < _types.length; i++)
                            GestureDetector(
                              onTap: () => setState(() => _selected = i),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                      color: _selected == i
                                          ? AppColors.green
                                          : AppColors.border,
                                      width: _selected == i ? 2 : 1),
                                ),
                                child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 40,
                                        height: 40,
                                        decoration: BoxDecoration(
                                            color: _types[i].$4,
                                            shape: BoxShape.circle),
                                        child: Icon(_types[i].$1,
                                            color: _types[i].$3),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(_types[i].$2,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.w700)),
                                    ]),
                              ),
                            ),
                        ],
                      ),
                      _label('المبلغ'),
                      const TextField(
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            hintText: '500', suffixText: 'ج.م'),
                      ),
                      _label('تاريخ الاستحقاق'),
                      const TextField(
                        decoration: InputDecoration(
                            hintText: '2025/05/30',
                            suffixIcon: Icon(Icons.calendar_today_outlined)),
                      ),
                      _label('ملاحظات (اختياري)'),
                      const TextField(
                        maxLines: 2,
                        decoration:
                            InputDecoration(hintText: 'مثل: فاتورة المنزل الرئيسي'),
                      ),
                    ]),
              ),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('حفظ الفاتورة'),
            ),
          ]),
        ),
      ),
    );
  }
}

###FILE: lib/screens/add_subscription_screen.dart
import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// إضافة اشتراك جديد
class AddSubscriptionScreen extends StatefulWidget {
  const AddSubscriptionScreen({super.key});
  @override
  State<AddSubscriptionScreen> createState() => _AddSubscriptionScreenState();
}

class _AddSubscriptionScreenState extends State<AddSubscriptionScreen> {
  final _name = TextEditingController();
  final _price = TextEditingController();
  bool _monthly = true;

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) return;
    Navigator.of(context).pop(Subscription(
        name,
        _monthly ? 'اشتراك شهري' : 'اشتراك سنوي',
        double.tryParse(_price.text) ?? 0,
        Icons.subscriptions,
        AppColors.blue));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: backBar(context, 'إضافة اشتراك'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
              controller: _name,
              decoration: const InputDecoration(hintText: 'اسم الخدمة')),
          const SizedBox(height: 12),
          TextField(
              controller: _price,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(hintText: 'السعر', suffixText: 'ج.م')),
          const SizedBox(height: 12),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: true, label: Text('شهري')),
              ButtonSegment(value: false, label: Text('سنوي')),
            ],
            selected: {_monthly},
            onSelectionChanged: (v) => setState(() => _monthly = v.first),
          ),
          const Spacer(),
          FilledButton(onPressed: _save, child: const Text('حفظ الاشتراك')),
        ]),
      ),
    );
  }
}

###FILE: lib/screens/calendar_screen.dart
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

###FILE: lib/widgets/common.dart
import 'package:flutter/material.dart';
import '../theme.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color color;
  final VoidCallback? onTap;
  const AppCard(
      {super.key,
      required this.child,
      this.padding = const EdgeInsets.all(14),
      this.color = AppColors.card,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
              color: AppColors.shadow, blurRadius: 12, offset: Offset(0, 4))
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  final String label;
  final Color color;
  final Color soft;
  const StatusChip(
      {super.key, required this.label, required this.color, required this.soft});
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration:
            BoxDecoration(color: soft, borderRadius: BorderRadius.circular(8)),
        child: Text(label,
            style: TextStyle(
                color: color, fontSize: 12, fontWeight: FontWeight.w700)),
      );
}

class LogoMark extends StatelessWidget {
  final double size;
  const LogoMark({super.key, this.size = 96});
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.navyDark, AppColors.blue]),
          borderRadius: BorderRadius.circular(size * 0.26),
          border: Border.all(color: Colors.white, width: size * 0.04),
        ),
        child: Stack(alignment: Alignment.center, children: [
          Icon(Icons.receipt_long, color: Colors.white, size: size * 0.55),
          Positioned(
            bottom: size * 0.14,
            right: size * 0.14,
            child: Container(
              decoration: const BoxDecoration(
                  color: AppColors.green, shape: BoxShape.circle),
              padding: EdgeInsets.all(size * 0.03),
              child: Icon(Icons.check, color: Colors.white, size: size * 0.22),
            ),
          ),
        ]),
      );
}

PreferredSizeWidget backBar(BuildContext context, String title,
    {List<Widget>? actions}) {
  return AppBar(
    title: Text(title),
    // In RTL, arrow_back_ios points right which is "back".
    leading: IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => Navigator.maybePop(context),
    ),
    actions: actions,
  );
}

###FILE: lib/screens/home_screen.dart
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

###FILE: lib/screens/invoice_details_screen.dart
import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// 7. تفاصيل الفاتورة
class InvoiceDetailsScreen extends StatelessWidget {
  final Invoice invoice;
  const InvoiceDetailsScreen({super.key, required this.invoice});

  Widget _row(IconData icon, String label, Widget value) => AppCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(children: [
          Icon(icon, color: AppColors.blue),
          const SizedBox(width: 10),
          Text(label,
              style: const TextStyle(
                  fontWeight: FontWeight.w700, color: AppColors.text)),
          const Spacer(),
          value,
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final paid = invoice.status == InvoiceStatus.paid;
    return Scaffold(
      appBar: backBar(context, 'تفاصيل الفاتورة'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          AppCard(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: SizedBox(
              width: double.infinity,
              child: Column(children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                      color: AppColors.yellowSoft, shape: BoxShape.circle),
                  child: Icon(invoice.icon, color: invoice.iconColor, size: 38),
                ),
                const SizedBox(height: 10),
                Text(invoice.title,
                    style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: AppColors.text)),
                const SizedBox(height: 6),
                Text(money(invoice.amount),
                    style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: AppColors.text)),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          _row(
              Icons.calendar_today,
              'تاريخ الاستحقاق',
              Text(invoice.date,
                  style: const TextStyle(color: AppColors.muted))),
          const SizedBox(height: 10),
          _row(
            Icons.verified_outlined,
            'الحالة',
            StatusChip(
              label: paid ? 'مدفوعة' : 'مستحقة',
              color: paid ? AppColors.greenDark : AppColors.red,
              soft: paid ? AppColors.greenSoft : AppColors.redSoft,
            ),
          ),
          const Spacer(),
          Row(children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.delete_outline, color: AppColors.red),
                label: const Text('حذف',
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
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit),
                label: const Text('تعديل'),
                style: FilledButton.styleFrom(
                    backgroundColor: AppColors.blue),
              ),
            ),
          ]),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }
}

###FILE: lib/widgets/invoice_tile.dart
import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import 'common.dart';

class InvoiceTile extends StatelessWidget {
  final Invoice invoice;
  final VoidCallback? onTap;
  const InvoiceTile({super.key, required this.invoice, this.onTap});

  @override
  Widget build(BuildContext context) {
    final paid = invoice.status == InvoiceStatus.paid;
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
              color: invoice.iconColor == AppColors.yellow
                  ? AppColors.yellowSoft
                  : AppColors.blueLight,
              borderRadius: BorderRadius.circular(12)),
          child: Icon(invoice.icon, color: invoice.iconColor),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(invoice.title,
                style: const TextStyle(
                    fontWeight: FontWeight.w800, color: AppColors.text)),
            const SizedBox(height: 4),
            Text(invoice.date,
                style: const TextStyle(color: AppColors.muted, fontSize: 12)),
          ]),
        ),
        StatusChip(
          label: paid ? 'مدفوعة' : 'مستحقة',
          color: paid ? AppColors.greenDark : AppColors.red,
          soft: paid ? AppColors.greenSoft : AppColors.redSoft,
        ),
      ]),
    );
  }
}

###FILE: lib/screens/invoices_screen.dart
import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/invoice_tile.dart';
import 'invoice_details_screen.dart';
import 'search_screen.dart';

/// 6. قائمة الفواتير
class InvoicesScreen extends StatefulWidget {
  const InvoicesScreen({super.key});
  @override
  State<InvoicesScreen> createState() => _InvoicesScreenState();
}

class _InvoicesScreenState extends State<InvoicesScreen> {
  int _filter = 0; // 0 all, 1 paid, 2 due

  @override
  Widget build(BuildContext context) {
    const labels = ['الكل', 'مدفوعة', 'مستحقة'];
    final list = SampleData.invoices.where((e) {
      if (_filter == 1) return e.status == InvoiceStatus.paid;
      if (_filter == 2) return e.status == InvoiceStatus.due;
      return true;
    }).toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('فواتيري'),
        leading: IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => const SearchScreen()))),
        actions: [
          IconButton(icon: const Icon(Icons.tune), onPressed: () {}),
          IconButton(icon: const Icon(Icons.menu), onPressed: () {}),
        ],
      ),
      body: Column(children: [
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              for (int i = 0; i < labels.length; i++)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ChoiceChip(
                    label: Text(labels[i]),
                    selected: _filter == i,
                    showCheckmark: false,
                    selectedColor: AppColors.green,
                    backgroundColor: AppColors.blueLight,
                    side: BorderSide.none,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    labelStyle: TextStyle(
                        fontWeight: FontWeight.w800,
                        color:
                            _filter == i ? Colors.white : AppColors.navy),
                    onSelected: (_) => setState(() => _filter = i),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) => InvoiceTile(
              invoice: list[i],
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => InvoiceDetailsScreen(invoice: list[i]))),
            ),
          ),
        ),
      ]),
    );
  }
}

###FILE: lib/screens/language_currency_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// اللغة والعملة
class LanguageCurrencyScreen extends StatefulWidget {
  const LanguageCurrencyScreen({super.key});
  @override
  State<LanguageCurrencyScreen> createState() => _LanguageCurrencyScreenState();
}

class _LanguageCurrencyScreenState extends State<LanguageCurrencyScreen> {
  String _lang = 'ar';
  String _cur = 'egp';

  Widget _opt(String title, String value, String group, void Function(String) set) =>
      RadioListTile<String>(
        title: Text(title),
        value: value,
        groupValue: group,
        activeColor: AppColors.green,
        onChanged: (v) => setState(() => set(v!)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: backBar(context, 'اللغة والعملة'),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('اللغة', style: TextStyle(fontWeight: FontWeight.w900)),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            _opt('العربية', 'ar', _lang, (v) => _lang = v),
            _opt('English', 'en', _lang, (v) => _lang = v),
          ]),
        ),
        const SizedBox(height: 16),
        const Text('العملة', style: TextStyle(fontWeight: FontWeight.w900)),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            _opt('جنيه مصري (ج.م)', 'egp', _cur, (v) => _cur = v),
            _opt('دولار أمريكي (\$)', 'usd', _cur, (v) => _cur = v),
          ]),
        ),
      ]),
    );
  }
}

###FILE: lib/screens/login_screen.dart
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

###FILE: lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/splash_screen.dart';
import 'theme.dart';

void main() => runApp(const FawateeryApp());

class FawateeryApp extends StatelessWidget {
  const FawateeryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'فواتيري',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      locale: const Locale('ar', 'EG'),
      supportedLocales: const [Locale('ar', 'EG')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) =>
          Directionality(textDirection: TextDirection.rtl, child: child!),
      home: const SplashScreen(),
    );
  }
}

###FILE: lib/screens/main_shell.dart
import 'package:flutter/material.dart';
import '../theme.dart';
import 'calendar_screen.dart';
import 'home_screen.dart';
import 'more_screen.dart';
import 'reports_screen.dart';

/// Bottom navigation: الرئيسية / التقويم / التقارير / المزيد
class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomeScreen(),
      const CalendarScreen(),
      const ReportsScreen(),
      const MoreScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(color: Colors.white, boxShadow: [
          BoxShadow(color: AppColors.shadow, blurRadius: 16)
        ]),
        child: NavigationBar(
          backgroundColor: Colors.white,
          indicatorColor: Colors.transparent,
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home, color: AppColors.green),
                label: 'الرئيسية'),
            NavigationDestination(
                icon: Icon(Icons.calendar_today_outlined),
                selectedIcon:
                    Icon(Icons.calendar_today, color: AppColors.green),
                label: 'التقويم'),
            NavigationDestination(
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart, color: AppColors.green),
                label: 'التقارير'),
            NavigationDestination(
                icon: Icon(Icons.grid_view),
                selectedIcon: Icon(Icons.grid_view, color: AppColors.green),
                label: 'المزيد'),
          ],
        ),
      ),
    );
  }
}

###FILE: lib/models.dart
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

###FILE: lib/screens/more_screen.dart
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

###FILE: lib/screens/notifications_screen.dart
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

###FILE: lib/screens/onboarding_screen.dart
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

###FILE: lib/screens/profile_edit_screen.dart
import 'package:flutter/material.dart';
import '../models.dart';
import '../widgets/common.dart';

/// تعديل الملف الشخصي
class ProfileEditScreen extends StatelessWidget {
  const ProfileEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: backBar(context, 'تعديل الملف الشخصي'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
              controller: TextEditingController(text: SampleData.userName),
              decoration: const InputDecoration(
                  hintText: 'الاسم', prefixIcon: Icon(Icons.person_outline))),
          const SizedBox(height: 12),
          TextField(
              controller: TextEditingController(text: SampleData.userEmail),
              decoration: const InputDecoration(
                  hintText: 'البريد الإلكتروني',
                  prefixIcon: Icon(Icons.mail_outline))),
          const Spacer(),
          FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('حفظ التغييرات')),
        ]),
      ),
    );
  }
}

###FILE: pubspec.yaml
name: fawateery
description: فواتيري - إدارة الفواتير والاشتراكات
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter
  intl: any

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0

flutter:
  uses-material-design: true

###FILE: lib/screens/reports_screen.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';

/// 9. تقارير المصروفات
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});
  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _DonutPainter extends CustomPainter {
  final List<double> values;
  final List<Color> colors;
  _DonutPainter(this.values, this.colors);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.14
      ..strokeCap = StrokeCap.butt;
    double start = -math.pi / 2;
    for (int i = 0; i < values.length; i++) {
      final sweep = 2 * math.pi * values[i];
      paint.color = colors[i];
      canvas.drawArc(rect.deflate(size.width * 0.07), start, sweep - 0.04,
          false, paint);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class _ReportsScreenState extends State<ReportsScreen> {
  bool _monthly = true;

  Widget _seg(String label, bool active, VoidCallback onTap) => Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
                color: active ? AppColors.navy : Colors.transparent,
                borderRadius: BorderRadius.circular(20)),
            alignment: Alignment.center,
            child: Text(label,
                style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: active ? Colors.white : AppColors.text)),
          ),
        ),
      );

  Widget _legend(Color c, String label, String pct) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: c, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(width: 8),
          Text(pct, style: const TextStyle(color: AppColors.muted)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    const colors = [AppColors.yellow, AppColors.blue, AppColors.green];
    const shares = [0.42, 0.28, 0.30];
    return Scaffold(
      appBar: AppBar(title: const Text('التقارير')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border)),
          child: Row(children: [
            _seg('شهري', _monthly, () => setState(() => _monthly = true)),
            _seg('سنوي', !_monthly, () => setState(() => _monthly = false)),
          ]),
        ),
        const SizedBox(height: 16),
        AppCard(
          child: Row(children: [
            SizedBox(
              width: 150,
              height: 150,
              child: Stack(alignment: Alignment.center, children: [
                CustomPaint(
                    size: const Size(150, 150),
                    painter: _DonutPainter(shares, colors)),
                Text(money(SampleData.totalExpenses),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontWeight: FontWeight.w900, fontSize: 16)),
              ]),
            ),
            const SizedBox(width: 20),
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _legend(AppColors.yellow, 'كهرباء', '42%'),
              _legend(AppColors.blue, 'مياه', '28%'),
              _legend(AppColors.green, 'إنترنت', '30%'),
            ]),
          ]),
        ),
        const SizedBox(height: 16),
        AppCard(
          child: SizedBox(
            height: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (int i = 0; i < SampleData.monthlyBars.length; i++)
                  Expanded(
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            height: 130 * SampleData.monthlyBars[i],
                            decoration: BoxDecoration(
                              color: i % 2 == 0
                                  ? AppColors.blue
                                  : AppColors.green,
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(6)),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(SampleData.months[i],
                              style: const TextStyle(
                                  fontSize: 9, color: AppColors.muted)),
                        ]),
                  ),
              ],
            ),
          ),
        ),
      ]),
    );
  }
}

###FILE: lib/screens/search_screen.dart
import 'package:flutter/material.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/invoice_tile.dart';
import 'invoice_details_screen.dart';

/// البحث في الفواتير (مع حالة فارغة)
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final res = SampleData.invoices
        .where((e) => e.title.contains(_q.trim()))
        .toList();
    return Scaffold(
      appBar: backBar(context, 'بحث'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
            autofocus: true,
            onChanged: (v) => setState(() => _q = v),
            decoration: const InputDecoration(
                hintText: 'ابحث في الفواتير', prefixIcon: Icon(Icons.search)),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: res.isEmpty
                ? const Center(
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.receipt_long,
                              size: 72, color: AppColors.border),
                          SizedBox(height: 8),
                          Text('لا توجد نتائج',
                              style: TextStyle(color: AppColors.muted)),
                        ]),
                  )
                : ListView.separated(
                    itemCount: res.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) => InvoiceTile(
                      invoice: res[i],
                      onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) =>
                                  InvoiceDetailsScreen(invoice: res[i]))),
                    ),
                  ),
          ),
        ]),
      ),
    );
  }
}

###FILE: lib/screens/settings_screen.dart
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

###FILE: lib/screens/splash_screen.dart
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'onboarding_screen.dart';

/// 1. شاشة البداية
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const OnboardingScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.navyDark, AppColors.navy, Color(0xFF0E5FB8)]),
        ),
        child: Stack(children: [
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 120,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                    colors: [AppColors.green, AppColors.greenDark]),
                borderRadius:
                    BorderRadius.only(topLeft: Radius.circular(200)),
              ),
            ),
          ),
          Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const LogoMark(size: 120),
              const SizedBox(height: 24),
              const Text('فواتيري',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.w900)),
              const Text('Fawateery',
                  style: TextStyle(
                      color: AppColors.green,
                      fontSize: 22,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 18),
              const Text('إدارة فواتيرك بكل سهولة',
                  style: TextStyle(color: Colors.white, fontSize: 15)),
              const SizedBox(height: 24),
              Row(mainAxisSize: MainAxisSize.min, children: [
                for (int i = 0; i < 3; i++)
                  Container(
                    margin: const EdgeInsets.all(3),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i == 0
                            ? AppColors.green
                            : const Color(0x66FFFFFF)),
                  ),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}

###FILE: lib/screens/subscriptions_screen.dart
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

###FILE: lib/theme.dart
import 'package:flutter/material.dart';

/// Colors sampled from the design board.
class AppColors {
  static const navy = Color(0xFF0B2C63);
  static const navyDark = Color(0xFF071B44);
  static const blue = Color(0xFF1E7FE0);
  static const blueLight = Color(0xFFDCEBFF);
  static const green = Color(0xFF1DBA6A);
  static const greenDark = Color(0xFF0E8F4F);
  static const greenSoft = Color(0xFFDDF6E8);
  static const red = Color(0xFFE53A3A);
  static const redSoft = Color(0xFFFFE3E8);
  static const yellow = Color(0xFFF5B316);
  static const yellowSoft = Color(0xFFFFF3D6);
  static const bg = Color(0xFFF1F6FD);
  static const card = Color(0xFFFFFFFF);
  static const text = Color(0xFF14233F);
  static const muted = Color(0xFF7A869A);
  static const border = Color(0xFFE3EAF5);
  static const shadow = Color(0x1A1E4B8F);
}

class AppTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.green,
      primary: AppColors.green,
      secondary: AppColors.blue,
      error: AppColors.red,
      surface: AppColors.card,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.bg,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.text,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
            color: AppColors.text, fontSize: 20, fontWeight: FontWeight.w800),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.green,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
          textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.border)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.border)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.green, width: 1.5)),
      ),
    );
  }

  static const headerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.navyDark, AppColors.navy, AppColors.blue],
  );
  static const greenGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [AppColors.green, AppColors.greenDark],
  );
}
