import 'package:flutter/material.dart';

class Praktikum22Responsive extends StatelessWidget {
  const Praktikum22Responsive({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum 2.2 - Responsif Dasar'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(
                      isMobile ? Icons.phone_android : Icons.tablet_mac,
                      color: Colors.blue,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        isMobile 
                          ? 'Mode Mobile (< 600px)\nLayout: Column' 
                          : 'Mode Tablet/Web (≥ 600px)\nLayout: Row',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                    Chip(
                      label: Text('${width.toInt()} px'),
                      backgroundColor: Colors.blue,
                      labelStyle: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: isMobile
                  ? Column(
                      children: _buildBoxes(),
                    )
                  : Row(
                      children: _buildBoxes(),
                    ),
            ),
            const SizedBox(height: 20),
            const Divider(),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Keterangan:\n'
                '• < 600px → Tampilan Mobile (Column)\n'
                '• ≥ 600px → Tampilan Tablet/Web (Row)',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildBoxes() {
    return [
      Expanded(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.red[300],
            borderRadius: BorderRadius.circular(12),
          ),
          height: 100,
          child: const Center(
            child: Text(
              'Box 1',
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        ),
      ),
      const SizedBox(width: 16, height: 16),
      Expanded(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.green[300],
            borderRadius: BorderRadius.circular(12),
          ),
          height: 100,
          child: const Center(
            child: Text(
              'Box 2',
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        ),
      ),
    ];
  }
}