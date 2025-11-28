// File: lib/main.dart
import 'package:flutter/material.dart';

class Tugas2Page extends StatelessWidget {
  const Tugas2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Tugas Mobile Flutter",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

// =========================================================
//                 IDENTITAS MAHASISWA
// =========================================================
class UserIdentity {
  static const String name = "Salina Putri Herawati";
  static const String nim = "2310631170048";
  static const String kelas = "F";
  static const String matkul = "Pemrograman Mobile";
  static const String dosen = "Irfan Sriyono Putro";
}

// =========================================================
//           HOMEPAGE — Dengan card identitas
// =========================================================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget identityCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.indigo.shade300, Colors.deepPurple.shade300],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8)],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.white,
            child: Text(
              UserIdentity.name[0],
              style: const TextStyle(fontSize: 32, color: Colors.black),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  UserIdentity.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  "NIM: ${UserIdentity.nim}",
                  style: const TextStyle(color: Colors.white),
                ),
                Text(
                  "Kelas: ${UserIdentity.kelas}",
                  style: const TextStyle(color: Colors.white),
                ),
                Text(
                  "Matkul: ${UserIdentity.matkul}",
                  style: const TextStyle(color: Colors.white),
                ),
                Text(
                  "Dosen: ${UserIdentity.dosen}",
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tugas Mobile - Input User"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            identityCard(),
            const SizedBox(height: 25),

            // Tombol ke halaman input
            ElevatedButton.icon(
              icon: const Icon(Icons.edit),
              label: const Text("Masuk ke Halaman Input"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                  horizontal: 22,
                ),
                textStyle: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const UserInputPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// =========================================================
//     HALAMAN INPUT — Mengembangkan kode asli dengan style
// =========================================================
class UserInputPage extends StatefulWidget {
  const UserInputPage({super.key});

  @override
  _UserInputPageState createState() => _UserInputPageState();
}

class _UserInputPageState extends State<UserInputPage> {
  String _inputText = "";
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget stylishBox(String text) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text.isEmpty ? "Belum ada input..." : text,
        style: const TextStyle(fontSize: 18),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User Input Enhanced")),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // TextField Input
            TextField(
              controller: _controller,
              onChanged: (value) {
                setState(() {
                  _inputText = value;
                });
              },
              decoration: const InputDecoration(
                labelText: "Masukkan teks",
                hintText: "Ketik sesuatu...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // OUTPUT lebih menarik
            stylishBox("You typed: $_inputText"),

            const SizedBox(height: 20),

            // Tombol Clear
            ElevatedButton(
              onPressed: () {
                _controller.clear();
                setState(() {
                  _inputText = "";
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text("Clear"),
            ),
          ],
        ),
      ),
    );
  }
}
