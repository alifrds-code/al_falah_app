import 'dart:convert';

// ignore_for_file: public_member_api_docs, sort_constructors_first
class KelasModel {
  final int? idKelas;
  final String namaKelas;
  KelasModel({this.idKelas, required this.namaKelas, int? idAsisten});

  Map<String, dynamic> toMap() {
    return {'id_kelas': idKelas, 'nama_kelas': namaKelas};
  }

  factory KelasModel.fromMap(Map<String, dynamic> map) {
    return KelasModel(
      idKelas: map['id_kelas'] != null ? map['id_kelas'] as int : null,
      namaKelas: map['nama_kelas'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory KelasModel.fromJson(String source) =>
      KelasModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
