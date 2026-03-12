import 'package:al_falah_app/database/sqflite_helper.dart';
import 'package:al_falah_app/models/model_kelas.dart';

class KelasController {
  // CREATE: Tambah Kelas Baru
  static Future<void> tambahKelas(KelasModel kelas) async {
    final dbs = await DBHelper.db();
    await dbs.insert('tb_kelas', kelas.toMap());
    print("Berhasil buat kelas: ${kelas.namaKelas}");
  }

  // READ: Tampilkan Semua Kelas + Nama Asisten (Logika LEFT JOIN)
  static Future<List<Map<String, dynamic>>> getDaftarKelasLengkap() async {
    final dbs = await DBHelper.db();

    // Perintah SQL untuk menggabungkan 3 tabel
    // Mengambil Nama Kelas dan Nama User (Asisten)
    final String sql = '''
      SELECT 
        tb_kelas.id_kelas, 
        tb_kelas.nama_kelas, 
        tb_users.nama AS nama_asisten 
      FROM tb_kelas
      LEFT JOIN tb_asisten_kelas ON tb_kelas.id_kelas = tb_asisten_kelas.id_kelas
      LEFT JOIN tb_users ON tb_asisten_kelas.id_user = tb_users.id_user
    ''';

    final List<Map<String, dynamic>> results = await dbs.rawQuery(sql);
    print("Data Kelas & Asisten ditarik: ${results.length} baris");
    return results;
  }

  // UPDATE: Edit Nama Kelas
  static Future<int> updateKelas(KelasModel kelas) async {
    final dbs = await DBHelper.db();
    return dbs.update(
      'tb_kelas',
      kelas.toMap(),
      where: 'id_kelas = ?',
      whereArgs: [kelas.idKelas],
    );
  }

  // DELETE: Hapus Kelas
  static Future<int> hapusKelas(int idKelas) async {
    final dbs = await DBHelper.db();
    return dbs.delete('tb_kelas', where: 'id_kelas = ?', whereArgs: [idKelas]);
  }
}
