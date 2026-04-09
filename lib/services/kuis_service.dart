import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/kuis_model.dart';

class KuisService {
  Future<List<Soal>> getUjianSoal(String wilayahTerpilih) async {
  try {
    final String response = await rootBundle.loadString('assets/soal_cpns.json');
    final data = json.decode(response);
    final kuisData = KuisData.fromJson(data);

    // 1. Ambil 23 soal umum secara acak
    List<Soal> semuaUmum = List.from(kuisData.soalUmum);
    semuaUmum.shuffle();
    // Gunakan .take(23) untuk memastikan hanya 23 yang diambil
    List<Soal> soalTerpilih = semuaUmum.take(23).toList();

    // 2. Ambil 10 soal wilayah
    if (kuisData.soalWilayah.containsKey(wilayahTerpilih)) {
      List<Soal> semuaWilayah = List.from(kuisData.soalWilayah[wilayahTerpilih]!);
      semuaWilayah.shuffle();
      
      // Ambil 10 soal wilayah
      List<Soal> soalWilayahTerpilih = semuaWilayah.take(10).toList();
      
      // GABUNGKAN ke soalTerpilih (23 + 10 = 33)
      soalTerpilih.addAll(soalWilayahTerpilih);
      
      print("Berhasil menggabungkan: ${soalTerpilih.length} soal"); // Untuk debug
    } else {
      print("Peringatan: Wilayah $wilayahTerpilih tidak ditemukan, hanya muncul 23 soal.");
    }

    // 3. Acak posisi final agar soal wilayah tidak selalu di paling bawah
    soalTerpilih.shuffle();

    return soalTerpilih;
  } catch (e) {
    print("Error Load Soal: $e");
    return [];
  }
}
}