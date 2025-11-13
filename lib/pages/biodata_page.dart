import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BiodataPage extends StatefulWidget {
  const BiodataPage({super.key});

  @override
  State<BiodataPage> createState() => _BiodataPageState();
}

class _BiodataPageState extends State<BiodataPage> {
  final _nameController = TextEditingController(text: 'deryl arsyil adzim');
  final _nimController = TextEditingController(text: '152022245');
  String _gender = 'Laki-laki';
  String _faculty = 'Informatika';
  DateTime? _selectedDate;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(1980),
      lastDate: now,
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nimController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String dateText = _selectedDate == null
        ? 'Pilih tanggal lahir'
        : DateFormat('dd MMMM yyyy').format(_selectedDate!);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 60,
            backgroundImage: AssetImage('assets/images/profile.jpg'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Nama Lengkap'),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _nimController,
            decoration: const InputDecoration(labelText: 'NIM'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text('Jenis Kelamin:'),
              const SizedBox(width: 12),
              Expanded(
                child: Row(
                  children: [
                    Radio<String>(
                      value: 'Laki-laki',
                      groupValue: _gender,
                      onChanged: (v) => setState(() => _gender = v!),
                    ),
                    const Text('Laki-laki'),
                    Radio<String>(
                      value: 'Perempuan',
                      groupValue: _gender,
                      onChanged: (v) => setState(() => _gender = v!),
                    ),
                    const Text('Perempuan'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _faculty,
            items: const [
              DropdownMenuItem(value: 'Informatika', child: Text('Informatika')),
              DropdownMenuItem(
                  value: 'Sistem Informasi', child: Text('Sistem Informasi')),
              DropdownMenuItem(
                  value: 'Teknik Elektro', child: Text('Teknik Elektro')),
            ],
            onChanged: (v) => setState(() => _faculty = v ?? _faculty),
            decoration: const InputDecoration(labelText: 'Program Studi'),
          ),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Tanggal Lahir'),
            subtitle: Text(dateText),
            trailing: ElevatedButton(
              onPressed: _pickDate,
              child: const Text('Pilih'),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Summary Biodata'),
                  content: Text(
                    'Nama: ${_nameController.text}\n'
                    'NIM: ${_nimController.text}\n'
                    'Jenis Kelamin: $_gender\n'
                    'Program Studi: $_faculty\n'
                    'Tanggal Lahir: ${_selectedDate != null ? DateFormat('dd MMM yyyy').format(_selectedDate!) : '-'}',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Tutup'),
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.save),
            label: const Text('Lihat Biodata (tidak disimpan)'),
          ),
        ],
      ),
    );
  }
}
