import 'package:flutter/material.dart';
import 'package:al_falah_app/controllers/kelas_controller.dart';
import 'package:al_falah_app/extensions/navigator.dart';
import 'package:al_falah_app/view/admin/form_kelas.dart';

// IMPORT GUDANG DESAIN KITA
import 'package:al_falah_app/utils/app_colors.dart';

class KelolaKelas extends StatefulWidget {
  const KelolaKelas({super.key});

  @override
  State<KelolaKelas> createState() => _KelolaKelasState();
}

class _KelolaKelasState extends State<KelolaKelas> {
  // Fungsi untuk narik data dari controller
  Future<List<Map<String, dynamic>>> _loadDataKelas() async {
    return await KelasController.getDaftarKelasLengkap();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, // Pake background abu-abu muda
      // APP BAR MODERN
      appBar: AppBar(
        title: const Text(
          'Kelola Kelas',
          style: TextStyle(
            color: AppColors.textHeading,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: AppColors.surface, // Background putih
        elevation: 0, // Flat design
        iconTheme: const IconThemeData(color: AppColors.textHeading),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: AppColors.borderLight,
            height: 1,
          ), // Garis bawah tipis
        ),
      ),

      // TOMBOL TAMBAH KELAS DI POJOK KANAN BAWAH (Ganti Emerald)
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary, // Emerald
        elevation: 4,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          // Pindah ke Form Kelas, NUNGGU form ditutup, lalu refresh layar (setState)
          // Biar kelas yang baru disimpen langsung muncul di daftar!
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FormKelas()),
          );

          // Refresh UI biar data terbarunya muncul
          setState(() {});
        },
      ),

      body: Column(
        children: [
          // SEARCH BAR ALA REACT TAILWIND
          Container(
            padding: const EdgeInsets.all(20),
            color: AppColors.surface,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari nama kelas...',
                hintStyle: const TextStyle(
                  color: AppColors.textHint,
                  fontSize: 14,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.textHint,
                  size: 20,
                ),
                filled: true,
                fillColor: AppColors.background,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      BorderSide.none, // Tanpa garis tepi, ngandelin fillColor
                ),
              ),
            ),
          ),

          // LIST DATA KELAS
          Expanded(
            // FUTURE BUILDER: Otomatis nungguin data dari database kelar ditarik
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: _loadDataKelas(),
              builder: (context, snapshot) {
                // 1. Kalau lagi loading (nunggu database)
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                }

                // 2. Kalau ada error di kodingan database lu
                if (snapshot.hasError) {
                  return Center(child: Text('Waduh error: ${snapshot.error}'));
                }

                // 3. Kalau databasenya kosong (belum ada kelas sama sekali)
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text(
                      'Belum ada data kelas nih, Bro.\nKlik tombol + buat nambah!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSubtitle,
                      ),
                    ),
                  );
                }

                // 4. Kalau datanya KETEMU! Tunjukin listnya
                final daftarKelas = snapshot.data!;

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  itemCount: daftarKelas.length,
                  itemBuilder: (context, index) {
                    final kelas = daftarKelas[index];

                    // INI DIA HASIL LEFT JOIN LU!
                    // Kalau nama_asisten null, kita ganti tulisannya pake ??
                    String namaAsisten =
                        kelas['nama_asisten'] ?? "Belum ada ustadz/asisten";

                    // DESAIN CARD BARU
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.borderLight),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.03),
                            blurRadius: 10,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ListTile(
                        // TAMBAHIN INI BIAR KARTUNYA BISA DI-KLIK
                        onTap: () {
                          // Nanti ini kita arahin ke context.push(DetailKelas(...))
                          print(
                            "Buka halaman detail kelas: ${kelas['nama_kelas']}",
                          );
                        },
                        contentPadding: const EdgeInsets.all(16),
                        title: Text(
                          kelas['nama_kelas'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppColors.textHeading,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Row(
                            children: [
                              // Badge Asisten Hijau Muda
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryLight,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  namaAsisten,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Tombol Edit Custom (Biru)
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.infoLight,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: IconButton(
                                icon: const Icon(
                                  Icons.edit_outlined,
                                  color: AppColors.info,
                                  size: 20,
                                ),
                                constraints:
                                    const BoxConstraints(), // Biar kotaknya gak kebesaran
                                padding: const EdgeInsets.all(8),
                                onPressed: () async {
                                  // PANGGIL FORM KELAS DENGAN MELEMPAR DATA LAMA!
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          FormKelas(kelasLama: kelas),
                                    ),
                                  );

                                  // Refresh UI setelah update kelas
                                  setState(() {});
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            // Tombol Delete Custom (Merah)
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.dangerLight,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: IconButton(
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: AppColors.danger,
                                  size: 20,
                                ),
                                constraints: const BoxConstraints(),
                                padding: const EdgeInsets.all(8),
                                onPressed: () {
                                  // Nanti buat fitur delete
                                  print("Hapus kelas ${kelas['nama_kelas']}");
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
