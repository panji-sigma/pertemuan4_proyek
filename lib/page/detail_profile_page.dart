import 'package:flutter/material.dart';

class DetailProfilePage extends StatelessWidget {
  const DetailProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blueGrey,
        title: Text("Detail Profile"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // FOTO + NAMA
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(
                      'https://i1.sndcdn.com/artworks-CaDOghyt9JznUCRv-Vo4SvA-t500x500.png',
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Sigma Boy",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey[800],
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Flutter Software Engineer",
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // CARD DATA DIRI
            _buildCard(
              title: "Data Pribadi",
              children: [
                _buildItem("Email", "watesigma@gmail.com"),
                _buildItem("No HP", "08123456789"),
                _buildItem("Alamat", "Jakarta, Indonesia"),
              ],
            ),

            // CARD PENDIDIKAN
            _buildCard(
              title: "Pendidikan",
              children: [
                _buildItem("Universitas", "Universitas Pamulang (Undip)"),
                _buildItem("Jurusan", "Sistem Informasi"),
                _buildItem("Tahun Lulus", "2022"),
              ],
            ),

            // CARD PENGALAMAN KERJA
            _buildCard(
              title: "Pengalaman Kerja",
              children: [
                _buildItem(
                  "Flutter Developer",
                  "PT Digital Maju (2023 - Sekarang)",
                ),
                _buildItem(
                  "Mobile Developer Intern",
                  "Startup MetaData (2021 - 2022)",
                ),
              ],
            ),

            // CARD STATISTIK
            _buildCard(
              title: "Statistik",
              children: [
                _buildItem("Total Project", "16"),
                _buildItem("Followers", "2300"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET CARD
  Widget _buildCard({required String title, required List<Widget> children}) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
            SizedBox(height: 10),
            Column(children: children),
          ],
        ),
      ),
    );
  }

  // ITEM BARIS DATA
  Widget _buildItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              title,
              style: TextStyle(
                color: Colors.grey[600],
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}