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
