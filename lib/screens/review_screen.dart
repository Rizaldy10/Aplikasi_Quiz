import 'package:flutter/material.dart';
import '../models/kuis_model.dart';

class ReviewScreen extends StatelessWidget {
  final List<Soal> daftarSoal;
  final List<int?> jawabanUser;

  ReviewScreen({required this.daftarSoal, required this.jawabanUser});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pembahasan Soal")),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: daftarSoal.length,
        itemBuilder: (context, index) {
          final soal = daftarSoal[index];
          final jwbUser = jawabanUser[index];
          final isBenar = jwbUser == soal.jawabanBenar;

          return Card(
            margin: const EdgeInsets.only(bottom: 20), 
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Soal Nomor ${index + 1}", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                  SizedBox(height: 10),
                  Text(soal.pertanyaan, style: TextStyle(fontSize: 16)),
                  SizedBox(height: 15),
                  
                  // Menampilkan pilihan dengan warna indikator
                  ...List.generate(soal.pilihan.length, (i) {
                    Color textColor = Colors.black;
                    IconData? icon;

                    if (i == soal.jawabanBenar) {
                      textColor = Colors.green;
                      icon = Icons.check_circle;
                    } else if (i == jwbUser && !isBenar) {
                      textColor = Colors.red;
                      icon = Icons.cancel;
                    }

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Icon(icon ?? Icons.circle_outlined, size: 20, color: textColor),
                          SizedBox(width: 10),
                          Expanded(child: Text(soal.pilihan[i], style: TextStyle(color: textColor, fontWeight: icon != null ? FontWeight.bold : FontWeight.normal))),
                        ],
                      ),
                    );
                  }),
                  
                  Divider(height: 30),
                  Container(
                    padding: EdgeInsets.all(10),
                    width: double.infinity,
                    decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(8)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Penjelasan:", style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 5),
                        Text(soal.penjelasan ?? "Tidak ada penjelasan untuk soal ini."),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}