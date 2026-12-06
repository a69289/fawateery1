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
