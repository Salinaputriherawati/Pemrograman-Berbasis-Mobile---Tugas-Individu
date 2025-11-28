// File: lib/main.dart
import 'package:flutter/material.dart';

// Import semua halaman tugas
import 'tugas1.dart';
import 'tugas2.dart';
import 'tugas3.dart';
import 'tugas4.dart';
import 'tugas5.dart';

void main() {
  runApp(const MenuApp());
}

class MenuApp extends StatelessWidget {
  const MenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menu Navigasi Tugas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const MenuPage(),
    );
  }
}

// ===============================
//   MENU PAGE
// ===============================
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  Widget buildMenuCard(
    BuildContext context,
    String title,
    Widget destinationPage,
  ) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontSize: 18)),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => destinationPage),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu Tugas Mobile"), centerTitle: true),

      // Background gradient biar keren
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4A60E0), Color(0xFF6A8DFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: ListView(
          children: [
            const SizedBox(height: 20),

            // Header identitas
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(.9),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Salina Putri Herawati",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text("NIM : 2310631170048"),
                  Text("Kelas : F"),
                  Text("Pemrograman Mobile"),
                ],
              ),
            ),

            const SizedBox(height: 25),
            const Text(
              "Daftar Tugas",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),

            // Menu navigasi ke halaman tugas
            buildMenuCard(context, "Tugas 1", const EtikaPlus()),
            buildMenuCard(context, "Tugas 2", const Tugas2Page()),
            buildMenuCard(context, "Tugas 3", const Tugas3Page()),
            buildMenuCard(context, "Tugas 4", const Tugas4Page()),
            buildMenuCard(context, "Tugas 5", const Tugas5Page()),
          ],
        ),
      ),
    );
  }
}
