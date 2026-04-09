import 'package:flutter/material.dart';
import '../models/kuis_model.dart';
import '../services/kuis_service.dart';
import 'result_screen.dart';
import 'dart:async';

class QuizScreen extends StatefulWidget {
  final String wilayah;
  
  // Menerima pilihan wilayah dari HomeScreen
  QuizScreen({required this.wilayah});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // State Variables
  List<Soal> daftarSoal = [];
  List<int?> jawabanUser = []; // Menyimpan index jawaban yang dipilih user
  int indexSekarang = 0;
  bool loading = true;
  int? jawabanDipilih; // Jawaban yang sedang aktif diklik di layar
  
  // Timer Variables
  int waktuTersisa = 1800; // 30 Menit (dalam detik)
  Timer? timer;

  @override
  void initState() {
    super.initState();
    muatDataSoal();
    mulaiTimer();
  }

  // Fungsi untuk mengambil data dari JSON melalui Service
  void muatDataSoal() async {
    try {
      // Memanggil fungsi getUjianSoal (Logika 23 umum + 10 wilayah)
      List<Soal> soalAmbil = await KuisService().getUjianSoal(widget.wilayah);
      
      if (mounted) {
        setState(() {
          daftarSoal = soalAmbil;
          // Inisialisasi list jawabanUser dengan null sebanyak jumlah soal
          jawabanUser = List.filled(soalAmbil.length, null);
          loading = false;
        });
      }
    } catch (e) {
      debugPrint("Gagal memuat soal: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: File JSON tidak ditemukan atau ID salah")),
        );
        Navigator.pop(context);
      }
    }
  }

  void mulaiTimer() {
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      if (waktuTersisa > 0) {
        setState(() => waktuTersisa--);
      } else {
        t.cancel();
        selesaiKuis(); // Otomatis selesai jika waktu habis
      }
    });
  }

  void simpanJawaban(int indexOpsi) {
    setState(() {
      jawabanDipilih = indexOpsi;
      jawabanUser[indexSekarang] = indexOpsi; // Simpan ke list permanen
    });
  }

  void soalBerikutnya() {
    if (indexSekarang < daftarSoal.length - 1) {
      setState(() {
        indexSekarang++;
        // Jika soal berikutnya sudah pernah dijawab sebelumnya (saat tombol Back ditekan)
        // tampilkan kembali jawaban yang pernah dipilih
        jawabanDipilih = jawabanUser[indexSekarang];
      });
    } else {
      selesaiKuis();
    }
  }

  void soalSebelumnya() {
    if (indexSekarang > 0) {
      setState(() {
        indexSekarang--;
        jawabanDipilih = jawabanUser[indexSekarang];
      });
    }
  }

  void selesaiKuis() {
    timer?.cancel();

    // Hitung Skor Akhir
    int skorAkhir = 0;
    for (int i = 0; i < daftarSoal.length; i++) {
      if (jawabanUser[i] == daftarSoal[i].jawabanBenar) {
        skorAkhir++;
      }
    }

    // Kirim semua data ke ResultScreen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          skor: skorAkhir,
          totalSoal: daftarSoal.length,
          daftarSoal: daftarSoal,
          jawabanUser: jawabanUser,
        ),
      ),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 10),
              Text("Sedang menyiapkan soal..."),
            ],
          ),
        ),
      );
    }

    Soal soalAktif = daftarSoal[indexSekarang];

    return Scaffold(
      appBar: AppBar(
        title: Text("Soal ${indexSekarang + 1} / ${daftarSoal.length}"),
        actions: [
          Center(
            child: Padding(
              padding: EdgeInsets.only(right: 15),
              child: Text(
                "${(waktuTersisa ~/ 60)}:${(waktuTersisa % 60).toString().padLeft(2, '0')}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Kategori Badge
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.orange[100],
                borderRadius: BorderRadius.circular(5)
              ),
              child: Text(soalAktif.kategori ?? "CPNS", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 15),
            Text(soalAktif.pertanyaan, style: TextStyle(fontSize: 18)),
            SizedBox(height: 25),
            
            // List Pilihan Jawaban
            Expanded(
              child: ListView.builder(
                itemCount: soalAktif.pilihan.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: jawabanDipilih == index ? Colors.blue[100] : Colors.white,
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(String.fromCharCode(65 + index)), // A, B, C, D
                      ),
                      title: Text(soalAktif.pilihan[index]),
                      onTap: () => simpanJawaban(index),
                    ),
                  );
                },
              ),
            ),

            // Navigasi Bawah
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (indexSekarang > 0)
                  ElevatedButton(
                    onPressed: soalSebelumnya,
                    child: Text("KEMBALI"),
                  )
                else
                  SizedBox(width: 10),
                
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[800]),
                  onPressed: jawabanDipilih == null ? null : soalBerikutnya,
                  child: Text(
                    indexSekarang == daftarSoal.length - 1 ? "SELESAI" : "LANJUT",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}