import 'package:flutter/material.dart';

// ======================================================
//                IDENTITAS MAHASISWA
// ======================================================
class StudentInfo {
  static const String name = "Salina Putri Herawati";
  static const String nim = "2310631170048";
  static const String kelas = "F";
  static const String matkul = "Pemrograman Mobile";
}

// ======================================================
//                   TUGAS 5 PAGE
// ======================================================
class Tugas5Page extends StatelessWidget {
  const Tugas5Page({super.key});

  @override
  Widget build(BuildContext context) {
    return const CallbackEnhancedPage();
  }
}

// ======================================================
//            CALLBACK DEMO DENGAN STYLE
// ======================================================
class CallbackEnhancedPage extends StatelessWidget {
  const CallbackEnhancedPage({super.key});

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Action: $message'),
        backgroundColor: Colors.indigo,
        duration: const Duration(seconds: 1),
      ),
    );

    debugPrint("Action performed: $message");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background gradient
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4C5FD7), Color(0xFF788BFF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                // Identitas Mahasiswa
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.9),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundColor: Colors.indigo,
                        child: Text(
                          StudentInfo.name[0],
                          style: const TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              StudentInfo.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text("NIM: ${StudentInfo.nim}"),
                            Text("Kelas: ${StudentInfo.kelas}"),
                            Text("Matkul: ${StudentInfo.matkul}"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                const Text(
                  "Callback Example",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 30),

                ElevatedButton.icon(
                  icon: const Icon(Icons.touch_app),
                  onPressed: () {
                    _showMessage(context, "ElevatedButton Pressed!");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.indigo,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  label: const Text(
                    "Press Me (ElevatedButton)",
                    style: TextStyle(fontSize: 16),
                  ),
                ),

                const SizedBox(height: 30),

                InkWell(
                  onTap: () {
                    _showMessage(context, "InkWell Tapped!");
                  },
                  onLongPress: () {
                    _showMessage(context, "InkWell Long Pressed!");
                  },
                  borderRadius: BorderRadius.circular(12),
                  splashColor: Colors.amber,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white.withOpacity(.2),
                    ),
                    child: const Text(
                      "Tap or Long Press Me (InkWell)",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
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
