import 'package:flutter/material.dart';
import '../models/menu.dart';
import '../models/pesanan.dart';

class MenuPage extends StatelessWidget {
  final List<Menu> daftarMenu;
  final List<Pesanan> daftarPesanan;
  final ValueChanged<Menu> onTambahPesanan;

  const MenuPage({
    super.key,
    required this.daftarMenu,
    required this.daftarPesanan,
    required this.onTambahPesanan,
  });

  int get totalItem =>
      daftarPesanan.fold(0, (sum, p) => sum + p.jumlah);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/pesanan'),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart),
                if (totalItem > 0)
                  Positioned(
                    right: -6,
                    top: -6,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.red,
                      child: Text(
                        '$totalItem',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: daftarMenu.length,
        itemBuilder: (context, i) {
          final m = daftarMenu[i];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Image.network(m.gambar, width: 56, height: 56, fit: BoxFit.cover),
              title: Text(m.nama),
              subtitle: Text('Rp ${m.harga}'),
              trailing: ElevatedButton(
                onPressed: () => onTambahPesanan(m),
                child: const Text('Tambah'),
              ),
            ),
          );
        },
      ),
    );
  }
}