import 'package:flutter/material.dart';
import 'dart:async';

class CuacaPage extends StatefulWidget {
  const CuacaPage({super.key});

  @override
  State<CuacaPage> createState() => _CuacaPageState();
}

class _CuacaPageState extends State<CuacaPage> {
  double temp = 28.0;
  int humidity = 70;
  String condition = 'Cerah Berawan';
  bool _sunUp = true;

  @override
  void initState() {
    super.initState();
    // Ganti siang/malam setiap 6 detik
    Timer.periodic(const Duration(seconds: 6), (t) {
      setState(() {
        _sunUp = !_sunUp;
        condition = _sunUp ? 'Cerah Berawan' : 'Mendung Ringan';
        temp = _sunUp ? 30.0 : 22.0;
        humidity = _sunUp ? 65 : 80;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              // Ikon cuaca statis (tidak berputar)
              Image.asset('assets/images/weather.jpg', width: 100, height: 100),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$temp°C',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(condition),
                  const SizedBox(height: 6),
                  Text('Kelembapan: $humidity%'),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: Icon(
                _sunUp ? Icons.wb_sunny : Icons.nightlight_round,
                size: 36,
                color: _sunUp ? Colors.orange : Colors.indigoAccent,
              ),
              title: Text(_sunUp ? 'Siang' : 'Malam'),
              subtitle: Text(_sunUp ? 'Cerah Berawan' : 'Mendung ringan'),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: ListTile(
              leading: Icon(Icons.thermostat),
              title: Text('Perkiraan'),
              subtitle: Text('Pagi: 24°C • Siang: 30°C • Malam: 22°C'),
            ),
          ),
        ],
      ),
    );
  }
}
