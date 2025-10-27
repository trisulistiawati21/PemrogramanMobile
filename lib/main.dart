import 'package:flutter/material.dart';
import 'feedback_form_page.dart'; // Pastikan file ini ada di folder lib

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Pribadi',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      home: const ProfilPribadiScreen(),
    );
  }
}

class ProfilPribadiScreen extends StatelessWidget {
  const ProfilPribadiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Pribadi App'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                const SizedBox(height: 20),

                // 🔹 Foto Profil
                const CircleAvatar(
                  radius: 80,
                  backgroundImage: AssetImage('assets/images/foto_profil.jpg'),
                  backgroundColor: Colors.grey,
                ),
                const SizedBox(height: 20),

                // 🔹 Nama Lengkap
                const Text(
                  'Tri Sulistiawati',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // 🔹 Info Pribadi
                _buildInfoRow(
                  icon: Icons.cake,
                  text:
                      'Sungai Rengas, Jl. Muara Bungo–Jambi, Simpang Rantau Gedang, 21 Juni 2005',
                ),
                const SizedBox(height: 10),
                _buildInfoRow(
                  icon: Icons.gamepad,
                  text: 'Membaca',
                ),
                const SizedBox(height: 25),

                // 🔹 Deskripsi Singkat
                const Text(
                  '"Pelajar dan pengembang yang memiliki minat kuat pada teknologi, '
                  'khususnya dalam pembuatan aplikasi mobile menggunakan Flutter."',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),

                // 🔹 Tombol ke Halaman Feedback
                ElevatedButton.icon(
                  icon: const Icon(Icons.feedback),
                  label: const Text('Isi Feedback'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FeedbackFormPage(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Widget pembantu untuk menampilkan baris info
  static Widget _buildInfoRow({
    required IconData icon,
    required String text,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.blue[700]),
        const SizedBox(width: 10),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
