import 'package:flutter/material.dart';

class Praktikum25MiniProject extends StatelessWidget {
  const Praktikum25MiniProject({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum 2.5 - Mini Project'),
        actions: [
          Chip(
            label: Text(isMobile ? 'MOBILE' : 'TABLET/WEB'),
            backgroundColor: isMobile ? Colors.blue : Colors.green,
            labelStyle: const TextStyle(color: Colors.white),
          ),
          const SizedBox(width: 10),
        ],
      ),
      drawer: isMobile ? _buildDrawer(context) : null,
      body: Row(
        children: [
          // Sidebar untuk tablet/web
          if (!isMobile) _buildSidebar(context),
          
          // Konten utama
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(isMobile),
                  const SizedBox(height: 20),
                  Expanded(
                    child: isMobile ? _buildList(context) : _buildGrid(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: isMobile ? _buildBottomNav(context) : null,
    );
  }

  Widget _buildHeader(bool isMobile) {
    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isMobile ? '📱 Tampilan Mobile' : '🖥️ Tampilan Tablet/Web',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isMobile
                  ? 'Menggunakan ListView untuk optimal di layar kecil'
                  : 'Menggunakan GridView untuk optimal di layar besar',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Text(
              'Total Item: 10',
              style: TextStyle(
                color: Colors.blue[700],
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(BuildContext context) {
    return ListView.separated(
      itemCount: 10,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) => ListTile(
        leading: CircleAvatar(
          backgroundColor: _getColorForIndex(index),
          child: Text(
            '${index + 1}',
            style: const TextStyle(color: Colors.white),
          ),
        ),
        title: Text('Produk ${index + 1}'),
        subtitle: Text('Deskripsi lengkap produk ${index + 1}'),
        trailing: const Icon(Icons.arrow_forward),
        onTap: () {
          _showSnackBar(context, 'Item ${index + 1} diklik');
        },
      ),
    );
  }

  Widget _buildGrid(BuildContext context) {
    return GridView.extent(
      maxCrossAxisExtent: 250,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: List.generate(
        10,
        (index) => Card(
          elevation: 4,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: _getColorForIndex(index),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Produk ${index + 1}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  'Deskripsi singkat produk ini',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  _showSnackBar(context, 'Produk ${index + 1} ditambahkan ke keranjang');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _getColorForIndex(index),
                  foregroundColor: Colors.white,
                ),
                child: const Text('Tambah ke Keranjang'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: 250,
      color: Colors.grey[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Menu',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ..._buildMenuItems(context, false), // false = bukan drawer
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[100],
            child: const Column(
              children: [
                Text(
                  'Praktikum Responsif & Adaptif',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '© 2024 Flutter Learning',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            height: 150,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.lightBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart,
                    size: 50,
                    color: Colors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Mini Project',
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          ..._buildMenuItems(context, true), // true = drawer
        ],
      ),
    );
  }

  List<Widget> _buildMenuItems(BuildContext context, bool isDrawer) {
    final menuItems = [
      {'icon': Icons.home, 'title': 'Beranda', 'message': 'Beranda diklik'},
      {'icon': Icons.shopping_cart, 'title': 'Produk', 'message': 'Produk diklik'},
      {'icon': Icons.favorite, 'title': 'Favorit', 'message': 'Favorit diklik'},
      {'icon': Icons.person, 'title': 'Profil', 'message': 'Profil diklik'},
      {'icon': Icons.settings, 'title': 'Pengaturan', 'message': 'Pengaturan diklik'},
      {'icon': Icons.info, 'title': 'Tentang', 'message': 'Tentang diklik'},
    ];

    return menuItems.map((item) {
      return ListTile(
        leading: Icon(item['icon'] as IconData),
        title: Text(item['title'] as String),
        trailing: const Icon(Icons.chevron_right, size: 16),
        onTap: () {
          // HANYA tutup drawer jika ini benar-benar drawer yang terbuka
          if (isDrawer) {
            Navigator.pop(context);
          }
          _showSnackBar(context, item['message'] as String);
        },
      );
    }).toList();
  }

  Widget _buildBottomNav(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      onTap: (index) {
        final messages = ['Beranda', 'Produk', 'Profil'];
        _showSnackBar(context, '${messages[index]} diklik');
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Beranda',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart),
          label: 'Produk',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profil',
        ),
      ],
    );
  }

  Color _getColorForIndex(int index) {
    final colors = [
      Colors.red.shade400,
      Colors.green.shade400,
      Colors.blue.shade400,
      Colors.orange.shade400,
      Colors.purple.shade400,
      Colors.teal.shade400,
      Colors.pink.shade400,
      Colors.indigo.shade400,
      Colors.amber.shade600,
      Colors.cyan.shade400,
    ];
    return colors[index % colors.length];
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(fontSize: 14),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        action: SnackBarAction(
          label: 'Tutup',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }
}