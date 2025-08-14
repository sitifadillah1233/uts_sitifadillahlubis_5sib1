import 'package:flutter/material.dart';
import '../models/pesanan.dart';
import '../models/menu.dart';

class PesananPage extends StatelessWidget {
  final List<Pesanan> daftarPesanan;
  final ValueChanged<Menu> onTambah; // tambah jumlah (berdasar menu)
  final ValueChanged<Pesanan> onKurangi; // kurangi jumlah item
  final ValueChanged<Pesanan> onHapus; // hapus item

  const PesananPage({
    super.key,
    required this.daftarPesanan,
    required this.onTambah,
    required this.onKurangi,
    required this.onHapus,
  });

  int get totalItem => daftarPesanan.fold(0, (sum, p) => sum + p.jumlah);

  int get totalHarga => daftarPesanan.fold(0, (sum, p) => sum + p.totalHarga);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pesanan')),
      body: daftarPesanan.isEmpty
          ? const Center(child: Text('Belum ada pesanan'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: daftarPesanan.length,
                    itemBuilder: (context, i) {
                      final p = daftarPesanan[i];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        child: ListTile(
                          leading: Image.network(
                            p.menu.gambar,
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                          ),
                          title: Text(p.menu.nama),
                          subtitle: Text(
                            'Harga: Rp ${p.menu.harga}\n'
                            'Jumlah: ${p.jumlah}\n'
                            'Total: Rp ${p.totalHarga}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                onPressed: () => onKurangi(p),
                                icon: const Icon(Icons.remove),
                              ),
                              IconButton(
                                onPressed: () => onTambah(p.menu),
                                icon: const Icon(Icons.add),
                              ),
                              IconButton(
                                onPressed: () => onHapus(p),
                                icon: const Icon(Icons.delete_outline),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const Divider(height: 0),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Item'),
                          Text('$totalItem'),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Harga'),
                          Text('Rp $totalHarga'),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
