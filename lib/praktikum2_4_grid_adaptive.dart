import 'package:flutter/material.dart';

class Praktikum24GridAdaptive extends StatelessWidget {
  const Praktikum24GridAdaptive({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum 2.4 - Grid Adaptif'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Card(
            color: Color.fromARGB(255, 188, 15, 214),
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(Icons.grid_view, color: Colors.purple),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'GridView.extent dengan maxCrossAxisExtent: 200\n'
                      'Grid akan otomatis menyesuaikan jumlah kolom berdasarkan lebar layar.',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: GridView.extent(
              maxCrossAxisExtent: 200,
              padding: const EdgeInsets.all(16),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: List.generate(
                12,
                (index) => Card(
                  elevation: 4,
                  color: _getColorForIndex(index),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _getIconForIndex(index),
                          size: 40,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Item ${index + 1}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Deskripsi ${index + 1}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getColorForIndex(int index) {
    final colors = [
      Colors.red,
      Colors.green,
      Colors.blue,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
      Colors.amber,
      Colors.cyan,
      Colors.deepOrange,
      Colors.lightGreen,
    ];
    return colors[index % colors.length];
  }

  IconData _getIconForIndex(int index) {
    final icons = [
      Icons.home,
      Icons.favorite,
      Icons.star,
      Icons.shopping_cart,
      Icons.person,
      Icons.email,
      Icons.settings,
      Icons.notifications,
      Icons.music_note,
      Icons.movie,
      Icons.book,
      Icons.sports,
    ];
    return icons[index % icons.length];
  }
}