import 'package:flutter/material.dart';
import '../widgets/contact_card.dart';

class KontakPage extends StatelessWidget {
  const KontakPage({super.key});

  List<Map<String, String>> getContacts() {
    return List.generate(15, (i) {
      final idx = i + 1;
      return {
        'name': 'Kontak $idx',
        'phone': '0812-3456-78${(10 + idx).toString().padLeft(2, '0')}',
        // 'image': 'assets/images/kontak$idx.jpg',
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final contacts = getContacts();
    return ListView.builder(
      itemCount: contacts.length,
      itemBuilder: (context, i) {
        final c = contacts[i];
        return ContactCard(name: c['name']!, phone: c['phone']!);
      },
    );
  }
}
