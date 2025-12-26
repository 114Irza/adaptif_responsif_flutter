import 'package:flutter/material.dart';

import 'praktikum2_1_mediaquery.dart';
import 'praktikum2_2_responsive_row_column.dart';
import 'praktikum2_3_layoutbuilder.dart';
import 'praktikum2_4_grid_adaptive.dart';
import 'praktikum2_5_mini_project_responsive.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum Responsif & Adaptif',
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const DashboardResponsiveAdaptive(),
    );
  }
}

class DashboardResponsiveAdaptive extends StatefulWidget {
  const DashboardResponsiveAdaptive({super.key});

  @override
  State<DashboardResponsiveAdaptive> createState() =>
      _DashboardResponsiveAdaptiveState();
}

class _DashboardResponsiveAdaptiveState
    extends State<DashboardResponsiveAdaptive> {
  bool _visible = false;
  bool _scaled = false;

  final List<Map<String, dynamic>> _practicums = const [
    {'title': '2.1 MediaQuery', 'screen': Praktikum21MediaQuery()},
    {'title': '2.2 Column ↔ Row', 'screen': Praktikum22Responsive()},
    {'title': '2.3 LayoutBuilder', 'screen': Praktikum23LayoutBuilder()},
    {'title': '2.4 Grid Adaptif', 'screen': Praktikum24GridAdaptive()},
    {'title': '2.5 Mini Project', 'screen': Praktikum25MiniProject()},
  ];

  @override
  void initState() {
    super.initState();
    // animasi saat halaman dibuka
    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() {
        _visible = true;
        _scaled = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum - Responsif & Adaptif'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          AnimatedOpacity(
            opacity: _visible ? 1 : 0,
            duration: const Duration(milliseconds: 800),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo, Colors.blue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Praktikum 2',
                    style: TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Desain Adaptif & Responsif di Flutter',
                    style: TextStyle(fontSize: 17, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),

          // animasi ikon
          const SizedBox(height: 16),
          Center(
            child: AnimatedScale(
              scale: _scaled ? 1 : 0.6,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutBack,
              child: Icon(
                Icons.devices,
                size: width < 500 ? 80 : 120,
                color: Colors.indigo,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // daftar modul
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: _practicums.map((data) {
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    title: Text(data['title'] as String,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => data['screen'] as Widget,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
