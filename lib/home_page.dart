import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'payment_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _bulan(int bulan) {
    const bulanIndo = [
      "",
      "Januari",
      "Februari",
      "Maret",
      "April",
      "Mei",
      "Juni",
      "Juli",
      "Agustus",
      "September",
      "Oktober",
      "November",
      "Desember"
    ];
    return bulanIndo[bulan];
  }

  // --- Widget reusable untuk kartu tiket ---
  Widget tiketCard(BuildContext context,
      {required String title,
      required String subtitle,
      required String harga,
      required String tanggal}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15), // jarak antar kartu
      height: 135,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          Text(
            subtitle,
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                harga,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 0, 79, 143),
                  fontSize: 24,
                ),
              ),
              GestureDetector(
                onTap: () {
                  String today =
                      "${DateTime.now().day} ${_bulan(DateTime.now().month)} ${DateTime.now().year}";
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Payment(
                        title: "$title - $subtitle",
                        harga: harga,
                        tanggal: today,
                      ),
                    ),
                  );
                },
                child: Container(
                  height: 30,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color.fromARGB(255, 0, 79, 143),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.add_shopping_cart,
                          color: Colors.white, size: 18),
                      const SizedBox(width: 5),
                      Text(
                        "Beli",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- Build UI utama ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); // kembali ke halaman sebelumnya
          },
        ),
        title: Text(
          "Ticket App",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(   // Ganti Column -> ListView
          children: [
            tiketCard(
              context,
              title: "Tiket untuk dewasa",
              subtitle: "Reguler",
              harga: "Rp. 300.000",
              tanggal: "22 Mei 2025",
            ),
            tiketCard(
              context,
              title: "Tiket untuk dewasa",
              subtitle: "VIP",
              harga: "Rp. 450.000",
              tanggal: "22 Mei 2025",
            ),
            tiketCard(
              context,
              title: "Tiket untuk Anak",
              subtitle: "Reguler",
              harga: "Rp. 150.000",
              tanggal: "22 Mei 2025",
            ),
            tiketCard(
              context,
              title: "Tiket untuk Anak",
              subtitle: "VIP",
              harga: "Rp. 250.000",
              tanggal: "22 Mei 2025",
            ),
          ],
        ),
      ),
    );
  }
}
