import 'package:flutter/material.dart';

class BeritaPage extends StatelessWidget {
  const BeritaPage({super.key});

  List<Map<String, String>> getNews() {
    // Berita otomatis contoh
    final beritaList = List.generate(1, (i) {
      return {
        'title': 'Berita #${i + 1}',
        'snippet': 'Ini adalah ringkasan singkat berita contoh nomor ${i + 1}.',
        'image': 'assets/images/berita1.jpg',
        'date': '2025-11-0${(i % 9) + 1}'
      };
    });
    beritaList.addAll([
      {
        'title': 'Warga Heboh dengan penemuan DINOSAURUS DI TAMAN BERMAIN',
        'snippet':
            'Heboh warga berbondong bondong datang untuk melihat penampakan mahluk zaman purba kala,jenis yang mereka lihat adalah dinosaurus yang di pajang di depan taman.',
        'image': 'assets/images/berita2.jpg',
        'date': '2025-11-09',
      },
      {
        'title': 'Akhirnya Srimulyani Mengakui',
        'snippet':
            'Mantan mentri Keuangan indonesia ini Mengakui Bahwa kewalahan dalam menangani kasus korupsi di indonesia terutama di kursi DPR.',
        'image': 'assets/images/berita3.jpg',
        'date': '2025-11-10',
      },
    ]);

    return beritaList;
  }

  @override
  Widget build(BuildContext context) {
    final news = getNews();
    return ListView.builder(
      itemCount: news.length,
      itemBuilder: (context, i) {
        final item = news[i];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              SizedBox(
                width: 110,
                height: 90,
                child: Image.asset(item['image']!, fit: BoxFit.cover),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['title']!,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(item['snippet']!),
                      const SizedBox(height: 6),
                      Text(item['date']!,
                          style: const TextStyle(
                              fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
