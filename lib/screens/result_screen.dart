import 'package:flutter/material.dart';
import '../models/kuis_model.dart';
import 'review_screen.dart';

class ResultScreen extends StatelessWidget {
  final int skor;
  final int totalSoal;
  final List<Soal> daftarSoal;
  final List<int?> jawabanUser;

  // Constructor untuk menerima data dari QuizScreen
  ResultScreen({
    required this.skor,
    required this.totalSoal,
    required this.daftarSoal,
    required this.jawabanUser,
  });

  @override
  Widget build(BuildContext context) {
    // Logika Kelulusan: Lulus jika benar >= 80% dari total soal (sekitar 26 soal)
    double persentase = (skor / totalSoal) * 100;

    bool isLulus = persentase>= 80;

    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isLulus 
                ? [Colors.green[400]!, Colors.green[800]!] 
                : [Colors.red[400]!, Colors.red[800]!],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              isLulus ? "SELAMAT! ANDA LULUS" : "TETAP SEMANGAT!",
              style: TextStyle(
                color: Colors.white, 
                fontSize: 26, 
                fontWeight: FontWeight.bold
              ),
            ),
            SizedBox(height: 20),
            
            // Lingkaran Skor Visual
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 160,
                  height: 160,
                  child: CircularProgressIndicator(
                    value: skor / totalSoal,
                    strokeWidth: 12,
                    backgroundColor: Colors.white24,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
                Text(
                  "${persentase.toStringAsFixed(0)}%",
                  style: TextStyle(
                    color: Colors.white, 
                    fontSize: 45, 
                    fontWeight: FontWeight.bold
                  ),
                ),
              ],
            ),
            SizedBox(height: 40),

            // Ringkasan Jawaban
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildResultRow("Benar", "$skor", Colors.green),
                    Divider(),
                    _buildResultRow("Salah", "${totalSoal - skor}", Colors.red),
                    Divider(),
                    _buildResultRow("Total Soal", "$totalSoal", Colors.black),
                  ],
                ),
              ),
            ),
            SizedBox(height: 40),

            // Tombol Lihat Pembahasan
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white, width: 2),
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReviewScreen(
                      daftarSoal: daftarSoal,
                      jawabanUser: jawabanUser,
                    ),
                  ),
                );
              },
              child: Text(
                "LIHAT PEMBAHASAN", 
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)
              ),
            ),
            SizedBox(height: 15),

            // Tombol Kembali ke Home
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: isLulus ? Colors.green[800] : Colors.red[800],
                minimumSize: Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: Text(
                "KEMBALI KE BERANDA", 
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi pembantu (helper) untuk membuat baris hasil agar kode lebih rapi
  Widget _buildResultRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 18)),
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}