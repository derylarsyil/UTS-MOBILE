import 'package:flutter/material.dart';

class ContactCard extends StatelessWidget {
  final String name;
  final String phone;
  final String? image;

  const ContactCard({super.key, required this.name, required this.phone, this.image});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: image != null ? AssetImage(image!) : null,
        child: image == null ? Text(name.isNotEmpty ? name[0] : '?') : null,
      ),
      title: Text(name),
      subtitle: Text(phone),
      trailing: IconButton(
        icon: const Icon(Icons.phone),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Panggil $phone (simulasi)')),
          );
        },
      ),
    );
  }
}
