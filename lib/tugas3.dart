// File: lib/tugas3.dart
import 'package:flutter/material.dart';

// =========================================================
//                IDENTITAS MAHASISWA
// =========================================================
class UserIdentity {
  static const String name = "Salina Putri Herawati";
  static const String nim = "2310631170048";
  static const String kelas = "F";
  static const String matkul = "Pemrograman Mobile";
}

// =========================================================
//      Tugas 3: Login Page (tanpa main() di file ini)
// =========================================================
class Tugas3Page extends StatefulWidget {
  const Tugas3Page({super.key});

  @override
  State<Tugas3Page> createState() => _Tugas3PageState();
}

class _Tugas3PageState extends State<Tugas3Page> {
  final TextEditingController _userCtrl = TextEditingController();
  final TextEditingController _passCtrl = TextEditingController();
  bool obscure = true;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _doLogin() {
    final user = _userCtrl.text.trim();
    // Demo: hanya tunjukkan snackbar. Ganti dengan validasi/logic mu.
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Login attempt: $user")));
    debugPrint("Login Attempt by: $user");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // gradient background agar seragam dengan tugas lain
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.tealAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock_outline, size: 90, color: Colors.white),
                const SizedBox(height: 12),
                const Text(
                  "Welcome Back!",
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),

                // Card identitas mahasiswa kecil
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Nama: ${UserIdentity.name}",
                        style: const TextStyle(color: Colors.white),
                      ),
                      Text(
                        "NIM: ${UserIdentity.nim}",
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),

                // Card login (putih)
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.95),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      // Username
                      TextField(
                        controller: _userCtrl,
                        decoration: InputDecoration(
                          labelText: "Username",
                          prefixIcon: const Icon(Icons.person_outline),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Password
                      TextField(
                        controller: _passCtrl,
                        obscureText: obscure,
                        decoration: InputDecoration(
                          labelText: "Password",
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            icon: Icon(
                              obscure ? Icons.visibility_off : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() => obscure = !obscure);
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      // Login button
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          minimumSize: const Size(double.infinity, 48),
                          backgroundColor: Colors.teal,
                        ),
                        onPressed: _doLogin,
                        child: const Text(
                          "LOGIN",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Forgot password
                      TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Forgot password tapped"),
                            ),
                          );
                        },
                        child: const Text("Forgot Password?"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
