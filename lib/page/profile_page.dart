import 'package:flutter/material.dart';
import 'package:pertemuan_4/page/detail_page.dart';
import 'package:pertemuan_4/page/detail_profile_page.dart';

class ProfilePage extends StatelessWidget {
  final String summary;
  final String pengalaman;

  const ProfilePage({
    super.key,
    required this.summary,
    required this.pengalaman,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              // HEADER + FOTO
              Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  width: double.infinity,
                  height: 200,
                  alignment: const Alignment(0.0, 2.5),
                  child: const CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(
                      'https://i1.sndcdn.com/artworks-CaDOghyt9JznUCRv-Vo4SvA-t500x500.png',
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 60),

              // NAMA (klik → detail profile)
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DetailProfilePage(),
                    ),
                  );
                },
                child: const Text(
                  "Sigma Boy",
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.blueGrey,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Jakarta, Indonesia",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black45,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                "Flutter Software Engineer",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 20),

              // CARD STATISTIK
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatColumn("Project", "16"),
                      _buildStatColumn("Followers", "2.3k"),
                      _buildStatColumn("Manager", "5"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // DATA DARI BERANDA
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Summary",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(summary),

                    const SizedBox(height: 15),

                    const Text(
                      "Pengalaman",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(pengalaman),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // BUTTON DETAIL (opsional)
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailPage(
                        summary: summary,
                        pengalaman: pengalaman,
                      ),
                    ),
                  );
                },
                child: const Text("Lihat Detail CV"),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // WIDGET STAT
  static Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.blueAccent,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}