import 'package:flutter/material.dart';

void main() {
  runApp(const MyBcaApp());
}

class MyBcaApp extends StatelessWidget {
  const MyBcaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // warna
  final Color bcaBlue = const Color(0xFF0060AF);
  final Color bcaAccent = const Color(0xFFF8F1FF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bcaBlue,
        elevation: 0,
        title: const Text(
          "myBCA",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),

      // ✅ BODY
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER
            Container(
              width: double.infinity,
              color: bcaBlue,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: const Text(
                "HALLO, SITI KHOLIFAH N",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),

            // KARTU SALDO
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "Rekening 901415380510",
                        style: TextStyle(color: Colors.cyan[800], fontSize: 13),
                      ),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        size: 18,
                        color: Colors.cyan,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "IDR",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          Text(
                            "100.000.000",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Icon(Icons.visibility_outlined, color: Colors.grey),
                    ],
                  ),
                ],
              ),
            ),

            // GRID MENU
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                mainAxisSpacing: 20,
                children: [
                  _buildMenuIcon(Icons.swap_horiz, "Transfer", Colors.blue),
                  _buildMenuIcon(
                    Icons.account_balance,
                    "Deposito",
                    Colors.orange,
                  ),
                  _buildMenuIcon(Icons.trending_up, "Welma", Colors.teal),
                  _buildMenuIcon(
                    Icons.event_note,
                    "Transaksi\nTerjadwal",
                    Colors.purple,
                  ),
                  _buildMenuIcon(
                    Icons.description,
                    "e-Statement",
                    Colors.lightBlue,
                  ),
                  _buildMenuIcon(
                    Icons.credit_card,
                    "Kredit",
                    Colors.deepOrange,
                  ),
                  _buildMenuIcon(Icons.wallet, "Flazz", Colors.indigo),
                  _buildMenuIcon(Icons.more_horiz, "Lainnya", Colors.grey),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Divider(thickness: 8, color: Color(0xFFEEEEEE)),

            // FAVORIT
            _buildSectionTitle("TRANSAKSI FAVORIT"),
            const SizedBox(height: 100),
          ],
        ),
      ),

      // ✅ BOTTOM NAV (INI POSISI YANG BENAR)
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: bcaBlue,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: 'QRIS'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Text("Selengkapnya", style: TextStyle(color: bcaBlue, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildMenuIcon(IconData icon, String label, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 30, color: color),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 10),
        ),
      ],
    );
  }
}
