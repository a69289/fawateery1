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
