import 'package:flutter/material.dart';
import 'package:al_falah_app/widgets/drawer_admin.dart';
import 'package:al_falah_app/extensions/navigator.dart'; // Buat context.push
import 'package:al_falah_app/view/admin/kelola_kelas.dart'; // Import halaman kelas
import 'package:al_falah_app/view/admin/kelola_asisten.dart'; // Import halaman asisten

// IMPORT GUDANG DESAIN KITA:
import 'package:al_falah_app/utils/app_colors.dart';
import 'package:al_falah_app/widgets/kartu_statistik.dart';
import 'package:al_falah_app/widgets/tombol_akses_cepat.dart';

class BerandaAdmin extends StatelessWidget {
  final String namaUser;
  final String emailUser;

  const BerandaAdmin({
    super.key,
    required this.namaUser,
    required this.emailUser,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, // Abu-abu super muda dari tema
      appBar: AppBar(
        // Desain Header dirombak ala referensi React (Assalamu'alaikum)
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Assalamu'alaikum,",
              style: TextStyle(fontSize: 12, color: AppColors.textSubtitle),
            ),
            Text(
              namaUser, // Tampilkan nama asli di sini
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textHeading,
              ),
            ),
          ],
        ),
        backgroundColor: AppColors.surface, // Background putih
        elevation: 0, // Hilangin bayangan biar flat modern
        iconTheme: const IconThemeData(
          color: AppColors.textHeading,
        ), // Ikon garis tiga warna gelap
      ),

      drawer: DrawerAdmin(namaUser: namaUser, emailUser: emailUser),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'RINGKASAN DATA',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textSubtitle, // gray-500
                letterSpacing:
                    1.2, // Agak direnggangin ala Tailwind uppercase tracking-wider
              ),
            ),
            const SizedBox(height: 12),

            // STATISTIK KARTU (Khas Dashboard) - Pake Widget Daur Ulang
            Row(
              children: [
                const Expanded(
                  child: KartuStatistik(
                    title: 'Total Kelas',
                    count: '5',
                    icon: Icons.class_,
                    iconColor: AppColors.warning, // Warna icon orange
                    bgColor:
                        AppColors.warningLight, // Background icon orange muda
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: KartuStatistik(
                    title: 'Total Jamaah',
                    count: '120',
                    icon: Icons.people,
                    iconColor: AppColors.info, // Warna icon biru
                    bgColor: AppColors.infoLight, // Background icon biru muda
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Expanded(
                  child: KartuStatistik(
                    title: 'Asisten Aktif',
                    count: '8',
                    icon: Icons.person_pin_circle,
                    iconColor: AppColors.primary, // Warna icon Emerald
                    bgColor:
                        AppColors.primaryLight, // Background icon Emerald muda
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: KartuStatistik(
                    title: 'Jadwal Bulan Ini',
                    count: '24',
                    icon: Icons.calendar_month,
                    iconColor: Colors.purple[600]!, // Warna custom dikit
                    bgColor: Colors.purple[50]!,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            const Text(
              'AKSES CEPAT',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textSubtitle,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 12),

            // MENU JALAN PINTAS - Dirombak Pake GridView Biar Jadi 2 Kolom Kotak
            GridView.count(
              crossAxisCount: 2, // Bikin 2 kolom kiri-kanan
              shrinkWrap: true, // Biar gak bentrok sama SingleChildScrollView
              physics:
                  const NeverScrollableScrollPhysics(), // Scroll dimatiin khusus grid ini
              crossAxisSpacing: 12, // Jarak antar kotak (horizontal)
              mainAxisSpacing: 12, // Jarak antar kotak (vertikal)
              childAspectRatio: 1.1, // Proporsi kotak biar pas tingginya
              children: [
                TombolAksesCepat(
                  title:
                      'Kelola Data Jamaah', // Gua tambahin 1 biar genap 4 kotak
                  icon: Icons.people,
                  iconColor: AppColors.primary,
                  bgColor: AppColors.primaryLight,
                  onTap: () {
                    print("Ke Kelola Jamaah");
                  },
                ),
                TombolAksesCepat(
                  title: 'Master Kelas',
                  icon: Icons.class_,
                  iconColor: AppColors.warning,
                  bgColor: AppColors.warningLight,
                  onTap: () {
                    // INI JALAN PINTAS KE HALAMAN KELOLA KELAS LU!
                    context.push(const KelolaKelas());
                  },
                ),
                TombolAksesCepat(
                  title: 'Akun Asisten',
                  icon: Icons.person_add,
                  iconColor: AppColors.info,
                  bgColor: AppColors.infoLight,
                  onTap: () {
                    // Nanti arahin ke form asisten
                    print("Ke Form Asisten");
                    context.push(
                      const KelolaAsisten(),
                    ); // Sementara ke kelola asisten dulu
                  },
                ),
                TombolAksesCepat(
                  title: 'Cetak Laporan',
                  icon: Icons.file_download,
                  iconColor:
                      AppColors.danger, // Gua pake merah rose buat laporan
                  bgColor: AppColors.dangerLight,
                  onTap: () {
                    print("Ke Laporan");
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
