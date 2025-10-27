import 'package:flutter/material.dart';

// --- 1. Model Data untuk Dosen (Tidak berubah) ---
class Dosen {
  final String nama;
  final String nidn;
  final String fotoUrl;
  final String email;
  final String keahlian;
  final String quote;

  const Dosen({
    required this.nama,
    required this.nidn,
    required this.fotoUrl,
    required this.email,
    required this.keahlian,
    required this.quote,
  });
}

// --- Daftar Data Dosen (Contoh Data) ---
final List<Dosen> daftarDosen = [
  Dosen(
    nama: 'Ahmad Nasukha, M.Kom.',
    nidn: '0012345678',                   
    email: 'Ahmad.Nasukha@uin.ac.id',
    keahlian: 'Kecerdasan Buatan & Machine Learning',
    fotoUrl: 'https://i.pravatar.cc/300?u=budi',
    quote: 'Teknologi adalah alat. Manusialah yang memberikan tujuan.',
  ),
  Dosen(
    nama: 'Dr. Indah Permatasari, M.T.',
    nidn: '0023456789',
    email: 'indah.permatasari@uin.ac.id',
    keahlian: 'Rekayasa Perangkat Lunak & Arsitektur Sistem',
    fotoUrl: 'https://i.pravatar.cc/300?u=indah',
    quote: 'Kode yang bersih adalah cerminan dari pikiran yang jernih.',
  ),
  Dosen(
    nama: 'Prof. Dr. Agus Wijaya, S.T., M.Sc.',
    nidn: '0034567890',
    email: 'agus.wijaya@uin.ac.id',
    keahlian: 'Jaringan Komputer & Keamanan Siber',
    fotoUrl: 'https://i.pravatar.cc/300?u=agus',
    quote: 'Dalam keamanan siber, kewaspadaan adalah pertahanan terbaik.',
  ),
  Dosen(
    nama: 'Dr. Rina Handayani, S.Kom., M.SI.',
    nidn: '0045678901',
    email: 'rina.handayani@uin.ac.id',
    keahlian: 'Sistem Informasi & Manajemen Proyek TI',
    fotoUrl: 'https://i.pravatar.cc/300?u=rina',
    quote: 'Informasi yang tepat waktu adalah aset paling berharga.',
  ),
];

// --- Titik Masuk Aplikasi ---
void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Palet warna kustom
    final Color primaryColor = Color(0xFF004d40); // Dark Teal
    final Color accentColor = Color(0xFFffc107); // Amber/Gold

    return MaterialApp(
      title: 'Profil Dosen App',
      theme: ThemeData(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: Color(0xFFf5f5f5), // Warm Grey
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: primaryColor,
          secondary: accentColor,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: primaryColor,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: DosenListScreen(),
    );
  }
}

// --- HALAMAN 1: DAFTAR DOSEN (Desain Baru) ---
class DosenListScreen extends StatelessWidget {
  const DosenListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Dosen'),
        centerTitle: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
        itemCount: daftarDosen.length,
        itemBuilder: (context, index) {
          final dosen = daftarDosen[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DosenDetailScreen(dosen: dosen),
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.only(bottom: 20.0),
              elevation: 5,
              shadowColor: Colors.black.withOpacity(0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18.0),
              ),
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18.0),
                  gradient: LinearGradient(
                    colors: [Colors.white, Color(0xFFf9f9f9)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Row(
                  children: [
                    Hero(
                      tag: 'dosen-foto-${dosen.nidn}',
                      child: CircleAvatar(
                        radius: 35,
                        backgroundImage: NetworkImage(dosen.fotoUrl),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dosen.nama,
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            dosen.keahlian,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right, color: Colors.grey[400]),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// --- HALAMAN 2: DETAIL DOSEN (Desain Baru) ---
class DosenDetailScreen extends StatelessWidget {
  final Dosen dosen;

  const DosenDetailScreen({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            pinned: true,
            stretch: true,
            backgroundColor: Theme.of(context).primaryColor,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: [StretchMode.zoomBackground],
              title: Text(
                dosen.nama,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              centerTitle: true,
              background: Hero(
                tag: 'dosen-foto-${dosen.nidn}',
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(dosen.fotoUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black.withOpacity(0.6), Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Informasi Akademik', context),
                  _buildInfoRow(Icons.badge_outlined, 'NIDN', dosen.nidn, context),
                  _buildInfoRow(Icons.email_outlined, 'Email', dosen.email, context),
                  const SizedBox(height: 20),
                  _buildSectionTitle('Bidang Keahlian', context),
                  Text(
                    dosen.keahlian,
                    style: TextStyle(fontSize: 16, height: 1.5, color: Colors.black87),
                  ),
                  const SizedBox(height: 20),
                  _buildSectionTitle('Quote', context),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border(
                        left: BorderSide(color: Theme.of(context).primaryColor, width: 4),
                      ),
                    ),
                    child: Text(
                      '"${dosen.quote}"',
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: Color(0xFF333333),
                      ),
                    ),
                  ),
                  const SizedBox(height: 100), // Beri ruang di bawah
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.secondary, size: 22),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
