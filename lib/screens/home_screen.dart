import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Daftar wilayah yang tersedia di JSON kita
  String wilayahDipilih = 'indonesia_umum';

  final List<Map<String, String>> daftarWilayah = [
    {'id': 'indonesia_umum', 'nama': 'Nasional (Umum)'},
    {'id': 'jawa_barat', 'nama': 'Jawa Barat'},
    {'id': 'jawa_tengah', 'nama': 'Jawa Tengah'},
    {'id': 'jawa_timur', 'nama': 'Jawa Timur'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo atau Icon
              Icon(Icons.assignment_ind_rounded, size: 100, color: Colors.blue[800]),
              SizedBox(height: 20),
              Text(
                "SIMULASI CPNS 2026",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue[900]),
              ),
              Text("Latihan 33 Soal Setiap Sesi", style: TextStyle(color: Colors.blueGrey)),
              SizedBox(height: 50),

              // Dropdown Pilih Wilayah
              Align(alignment: Alignment.centerLeft, child: Text("Pilih Wilayah Ujian:", style: TextStyle(fontWeight: FontWeight.bold))),
              SizedBox(height: 10),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: wilayahDipilih,
                    isExpanded: true,
                    items: daftarWilayah.map((wilayah) {
                      return DropdownMenuItem(
                        value: wilayah['id'],
                        child: Text(wilayah['nama']!),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() => wilayahDipilih = val!);
                    },
                  ),
                ),
              ),
              SizedBox(height: 30),

              // Tombol Mulai
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[800],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuizScreen(wilayah: wilayahDipilih),
                      ),
                    );
                  },
                  child: Text("MULAI SIMULASI", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}