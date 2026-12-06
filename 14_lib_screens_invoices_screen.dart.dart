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
