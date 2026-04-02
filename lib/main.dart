// Nama: MUHAMMAD TARMIZI
// NIM: C030324046
// Kelas: PPB

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ==================== ROOT WIDGET ====================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Saya',
      debugShowCheckedModeBanner: false,

      // ===== CUSTOM THEME (WAJIB) =====
      theme: ThemeData(
        useMaterial3: true,
        // Seed color untuk warna utama (biru tua)
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        // AppBar theme
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
        // Card theme
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        // Font custom untuk seluruh teks (BONUS FONT CUSTOM)
        fontFamily: 'Poppins',
      ),

      home: const ProfilePage(),
    );
  }
}

// ==================== HALAMAN PROFIL (STATELESSWIDGET) ====================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      // ----- 1. APPBAR DENGAN JUDUL DAN ACTION ICON (WAJIB) -----
      appBar: AppBar(
        title: const Text('Profil Saya'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: 'Bagikan profil',
            onPressed: () {
              // Aksi sederhana: tampilkan snackbar
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profil akan dibagikan'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit profil',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Fitur edit segera hadir'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ----- 2. FOTO PROFIL LINGKARAN + NAMA & BIO (WAJIB) -----
            // BONUS: menggunakan gambar dari assets (profile.jpg)
            CircleAvatar(
              radius: 70,
              backgroundImage: const AssetImage('assets/images/FotoMuhammadTarmizi.jpg'),
              // Fallback jika gambar belum ada
              onBackgroundImageError: (_, __) {},
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: colorScheme.primary, width: 4),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Nama
            Text(
              'MUHAMMAD TARMIZI',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 8),

            // Bio
            Text(
              'Mahasiswa Politeknik Negeri Banjarmasin',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),

            // ----- 3. MINIMAL 4 INFO CARD (WAJIB) -----
            // Info Card 1: Email
            _buildInfoCard(
              icon: Icons.email,
              iconColor: Colors.red,
              title: 'Email',
              subtitle: 'mhmmadtarmizi@gmail.com',
            ),
            const SizedBox(height: 12),

            // Info Card 2: Phone
            _buildInfoCard(
              icon: Icons.phone,
              iconColor: Colors.green,
              title: 'Telepon',
              subtitle: '+6285148045536',
            ),
            const SizedBox(height: 12),

            // Info Card 3: Lokasi
            _buildInfoCard(
              icon: Icons.location_on,
              iconColor: Colors.blue,
              title: 'Lokasi',
              subtitle: 'Banjarmasin, Kalimantan Selatan',
            ),
            const SizedBox(height: 12),

            // Info Card 4: Hobi / Kreatif (sesuai instruksi: dll bebas)
            _buildInfoCard(
              icon: Icons.code,
              iconColor: Colors.purple,
              title: 'Minat',
              subtitle: 'Flutter Developer | Mobile Enthusiast',
            ),
            const SizedBox(height: 24),

            // ----- 4. DUA TOMBOL DENGAN STYLING BERBEDA (WAJIB) -----
            // Tombol 1: ElevatedButton dengan icon (styling 1)
            ElevatedButton.icon(
              onPressed: () {
                _showDialog(context, 'Halo!', 'Terima kasih sudah melihat profil saya 🙌');
              },
              icon: const Icon(Icons.favorite),
              label: const Text('Sapa Saya'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                backgroundColor: colorScheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Tombol 2: OutlinedButton + animasi sederhana (BONUS ANIMASI)
            // Menggunakan widget custom dengan animasi scale saat ditekan
            AnimatedPressButton(
              onPressed: () {
                _showDialog(context, 'Info', 'Ini adalah tombol dengan animasi scale! ✨');
              },
              child: OutlinedButton.icon(
                onPressed: null, // event akan ditangani oleh AnimatedPressButton
                icon: const Icon(Icons.star_border),
                label: const Text('Animasi Tekan'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  side: BorderSide(color: colorScheme.primary, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== FUNGSI PEMBANTU UNTUK INFO CARD =====
  Widget _buildInfoCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: iconColor.withOpacity(0.2),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // Aksi ketika card ditekan (opsional)
        },
      ),
    );
  }

  // ===== FUNGSI UNTUK MENAMPILKAN DIALOG =====
  void _showDialog(BuildContext context, String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

// ==================== WIDGET ANIMASI SEDERHANA (BONUS) ====================
// Tombol dengan efek scale animasi saat ditekan (StatefulWidget)
class AnimatedPressButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget child;

  const AnimatedPressButton({
    super.key,
    required this.onPressed,
    required this.child,
  });

  @override
  State<AnimatedPressButton> createState() => _AnimatedPressButtonState();
}

class _AnimatedPressButtonState extends State<AnimatedPressButton> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _scale = 0.95);
      },
      onTapUp: (_) {
        setState(() => _scale = 1.0);
        widget.onPressed();
      },
      onTapCancel: () {
        setState(() => _scale = 1.0);
      },
      child: Transform.scale(
        scale: _scale,
        child: widget.child,
      ),
    );
  }
}