import 'package:flutter/material.dart';

class Praktikum21MediaQuery extends StatelessWidget {
  const Praktikum21MediaQuery({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum 2.1 - MediaQuery'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              margin: const EdgeInsets.all(20),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(Icons.screen_share, size: 50, color: Colors.blue),
                    const SizedBox(height: 20),
                    Text(
                      'Lebar Layar: ${width.toInt()} px',
                      style: const TextStyle(fontSize: 20),
                    ),
                    Text(
                      'Tinggi Layar: ${height.toInt()} px',
                      style: const TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Orientasi: ${orientation == Orientation.portrait ? 'Portrait' : 'Landscape'}',
                      style: const TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'MediaQuery mengembalikan informasi tentang ukuran dan konfigurasi perangkat saat ini.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}