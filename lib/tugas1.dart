import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(EtikaPlus());
}

class EtikaPlus extends StatelessWidget {
  const EtikaPlus({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "eTika+",
      theme: ThemeData(
        brightness: Brightness.light,
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

// ------------------------------------------------------
// 1. SPLASH SCREEN ANIMASI
// ------------------------------------------------------
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> scaleAnim;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..forward();

    scaleAnim = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ScaleTransition(
          scale: scaleAnim,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.shield_outlined, size: 100, color: Colors.indigo),
              SizedBox(height: 15),
              Text(
                "eTika+",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              Text("Etika & Manfaat Teknologi Informasi"),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------
// IDENTITAS USER
// ------------------------------------------------------
class UserIdentity {
  static const String name = "Salina Putri Herawati";
  static const String nim = "2310631170048";
  static const String className = "F";
  static const String campus = "Universitas Singaperbangsa Karawang";
}

// ------------------------------------------------------
// 2. HOMEPAGE
// ------------------------------------------------------
class HomePage extends StatelessWidget {
  final List<String> quotes = [
    "Gunakan teknologi untuk kebaikan, bukan kerusakan.",
    "Privasi adalah hak, bukan fitur.",
    "Etika adalah pondasi dunia digital.",
    "Teknologi berkembang, tanggung jawab ikut berkembang.",
    "Informasi cepat bukan berarti benar.",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("eTika+"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Selamat Datang,", style: TextStyle(fontSize: 20)),
            Text(
              UserIdentity.name,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // Navigasi Card 3D
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _navCard(
                  icon: Icons.person,
                  title: "Profil",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ProfilePage()),
                  ),
                ),
                _navCard(
                  icon: Icons.menu_book,
                  title: "Artikel",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ArticlePage()),
                  ),
                ),
              ],
            ),

            SizedBox(height: 25),

            Text(
              "Quotes Hari Ini:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Container(
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.indigo.withOpacity(.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                quotes[Random().nextInt(quotes.length)],
                style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.indigo, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black26, blurRadius: 10, spreadRadius: 1),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 55, color: Colors.white),
            SizedBox(height: 10),
            Text(title, style: TextStyle(fontSize: 20, color: Colors.white)),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------
// 3. PROFILE PAGE – creative student card
// ------------------------------------------------------
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Identitas")),
      body: Center(
        child: Container(
          width: 320,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade600, Colors.purple.shade600],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 45,
                backgroundColor: Colors.white,
                child: Text(
                  UserIdentity.name[0],
                  style: TextStyle(fontSize: 36, color: Colors.black),
                ),
              ),
              SizedBox(height: 15),
              Text(
                UserIdentity.name,
                style: TextStyle(fontSize: 22, color: Colors.white),
              ),
              Text(
                "NIM: ${UserIdentity.nim}",
                style: TextStyle(color: Colors.white70),
              ),
              Text(
                "Kelas: ${UserIdentity.className}",
                style: TextStyle(color: Colors.white70),
              ),
              Text(
                "Kampus: ${UserIdentity.campus}",
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------
// 4. ARTICLE PAGE – stylish magazine style
// ------------------------------------------------------
class ArticlePage extends StatelessWidget {
  final String content = '''
Penyebaran informasi yang cepat memiliki dampak positif dan negatif.
Teknologi memberikan kemudahan, tetapi juga menimbulkan ancaman seperti penyalahgunaan data, privasi, dan cyber crime.

Etika penggunaan teknologi diperlukan agar masyarakat memanfaatkan teknologi secara bijak. Etika mencakup:
- Tidak menyalahgunakan informasi
- Menghindari penyebaran hoaks
- Menghargai hak cipta
- Menjaga data pribadi orang lain
- Tidak melakukan hacking / cracking

Kesimpulan:
Teknologi bermanfaat ketika digunakan dengan tanggung jawab.
  ''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Artikel Etika TIK")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.network(
                  "https://images.unsplash.com/photo-1550745165-9bc0b252726f",
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Etika & Manfaat Teknologi Dalam Penyebaran Informasi",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
              SizedBox(height: 10),
              Text(content, style: TextStyle(fontSize: 16, height: 1.4)),
              SizedBox(height: 20),
              Divider(),
              Text(
                "Sumber: INNOVATIVE Journal 2023",
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
