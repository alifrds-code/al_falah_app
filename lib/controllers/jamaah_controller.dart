import 'package:al_falah_app/database/sqflite_helper.dart';
import 'package:al_falah_app/models/model_jamaah.dart';

class JamaahController {
  // 1. CREATE: Tambah Jamaah Baru
  static Future<void> tambahJamaah(JamaahModel jamaah) async {
    final dbs = await DBHelper.db();
    await dbs.insert('tb_jamaah', jamaah.toMap());
    print("Berhasil tambah jamaah: ${jamaah.namaLengkap}");
  }

  // 2. READ: Tampilkan Semua Jamaah + Nama Kelasnya
  static Future<List<Map<String, dynamic>>> getSemuaJamaah() async {
    final dbs = await DBHelper.db();

    final String sql = '''
      SELECT 
        tb_jamaah.*, 
        tb_kelas.nama_kelas 
      FROM tb_jamaah
      LEFT JOIN tb_kelas ON tb_jamaah.id_kelas = tb_kelas.id_kelas
    ''';

    return await dbs.rawQuery(sql);
  }

  // 3. UPDATE: Edit Biodata Jamaah
  static Future<int> updateJamaah(JamaahModel jamaah) async {
    final dbs = await DBHelper.db();
    return dbs.update(
      'tb_jamaah',
      jamaah.toMap(),
      where: 'id_jamaah = ?',
      whereArgs: [jamaah.idJamaah],
    );
  }

  // 4. DELETE: Hapus Jamaah
  static Future<int> hapusJamaah(int idJamaah) async {
    final dbs = await DBHelper.db();
    return dbs.delete(
      'tb_jamaah',
      where: 'id_jamaah = ?',
      whereArgs: [idJamaah],
    );
  }
}
