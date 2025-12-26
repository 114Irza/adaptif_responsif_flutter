import 'package:flutter/material.dart';

class Praktikum23LayoutBuilder extends StatelessWidget {
  const Praktikum23LayoutBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum 2.3 - LayoutBuilder'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Card(
              color: Color.fromARGB(255, 224, 142, 8),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Row(
                  children: [
                    Icon(Icons.build, color: Colors.orange),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'LayoutBuilder memberikan constraints dari parent widget.\n'
                        'Berguna untuk responsif lokal (hanya bagian tertentu).',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isNarrow = constraints.maxWidth < 500;
                  
                  return Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isNarrow ? Colors.blue[100] : Colors.orange[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              isNarrow ? Icons.view_column : Icons.view_agenda,
                              color: isNarrow ? Colors.blue : Colors.orange,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              isNarrow 
                                ? 'Mode Sempit (< 500px): Column' 
                                : 'Mode Lebar (≥ 500px): Row',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: isNarrow ? Colors.blue : Colors.orange,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Expanded(
                        child: isNarrow
                            ? Column(
                                children: _buildItems(),
                              )
                            : Row(
                                children: _buildItems(),
                              ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildItems() {
    return [
      Expanded(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.blue[300],
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Text(
              'Item A',
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
          ),
        ),
      ),
      const SizedBox(width: 16, height: 16),
      Expanded(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.orange[300],
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Center(
            child: Text(
              'Item B',
              style: TextStyle(fontSize: 24, color: Colors.white),
            ),
          ),
        ),
      ),
    ];
  }
}