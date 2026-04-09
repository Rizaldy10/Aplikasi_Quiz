import 'dart:convert';

class KuisData {
  final List<Soal> soalUmum;
  final Map<String, List<Soal>> soalWilayah;

  KuisData({required this.soalUmum, required this.soalWilayah});

  factory KuisData.fromJson(Map<String, dynamic> json) {
    var soalUmumList = json['soal_umum'] as List;
    List<Soal> umum = soalUmumList.map((i) => Soal.fromJson(i)).toList();

    var soalWilayahMap = json['soal_wilayah'] as Map<String, dynamic>;
    Map<String, List<Soal>> wilayah = {};
    
    soalWilayahMap.forEach((key, value) {
      var list = value as List;
      wilayah[key] = list.map((i) => Soal.fromJson(i)).toList();
    });

    return KuisData(soalUmum: umum, soalWilayah: wilayah);
  }
}

class Soal {
  final dynamic id;
  final String? kategori;
  final String pertanyaan;
  final List<String> pilihan;
  final int jawabanBenar;
  final String? penjelasan;

  Soal({
    required this.id,
    this.kategori,
    required this.pertanyaan,
    required this.pilihan,
    required this.jawabanBenar,
    this.penjelasan,
  });

  factory Soal.fromJson(Map<String, dynamic> json) {
    return Soal(
      id: json['id'],
      kategori: json['kategori'],
      pertanyaan: json['pertanyaan'],
      pilihan: List<String>.from(json['pilihan']),
      jawabanBenar: json['jawaban_benar'],
      penjelasan: json['penjelasan'],
    );
  }
}