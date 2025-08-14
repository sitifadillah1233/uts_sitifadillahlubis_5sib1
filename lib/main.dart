import 'package:flutter/material.dart';
import 'models/menu.dart';
import 'models/pesanan.dart';
import 'pages/menu_page.dart';
import 'pages/pesanan_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<Menu> daftarMenu = [
    Menu(
    id: 1,
    nama: 'Coffe Hitam',
    harga: 10000,
    gambar: 'assets/images/coffe hitam.jpeg',
  ),
  Menu(
    id: 2,
    nama: 'Coffe Latte',
    harga: 15000,
    gambar: 'assets/images/coffe latte.jpeg',
  ),
  Menu(
    id: 3,
    nama: 'Menu Lain',
    harga: 12000,
    gambar: 'assets/images/download.jpg',
  ),
  ];

  final List<Pesanan> daftarPesanan = [];

  // === Aksi ===
  void tambahPesanan(Menu menu) {
    setState(() {
      final idx = daftarPesanan.indexWhere((p) => p.menu.id == menu.id);
      if (idx >= 0) {
        daftarPesanan[idx].jumlah++;
      } else {
        daftarPesanan.add(Pesanan(menu: menu));
      }
    });
  }

  void kurangiPesanan(Pesanan pesanan) {
    setState(() {
      if (pesanan.jumlah > 1) {
        pesanan.jumlah--;
      } else {
        daftarPesanan.remove(pesanan);
      }
    });
  }

  void hapusPesanan(Pesanan pesanan) {
    setState(() {
      daftarPesanan.remove(pesanan);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Pemesanan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: MenuPage(
        daftarMenu: daftarMenu,
        daftarPesanan: daftarPesanan,
        onTambahPesanan: tambahPesanan,
      ),
      routes: {
        '/pesanan': (context) => PesananPage(
              daftarPesanan: daftarPesanan,
              onTambah: tambahPesanan,
              onKurangi: kurangiPesanan,
              onHapus: hapusPesanan,
            ),
      },
    );
  }
}