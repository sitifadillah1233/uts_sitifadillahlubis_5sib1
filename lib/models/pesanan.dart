import 'menu.dart';

class Pesanan {
  final Menu menu;
  int jumlah;

  Pesanan({required this.menu, this.jumlah = 1});

  int get totalHarga => menu.harga * jumlah;
}