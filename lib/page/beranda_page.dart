import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final Function(String, String) onDataSubmit;

  const BerandaPage({super.key, required this.onDataSubmit});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final TextEditingController summaryController = TextEditingController();
  final TextEditingController pengalamanController = TextEditingController();

  // KONFIRMASI SUBMIT (gabungan alert + toast)
  void _confirmSubmit() {
    SimpleAlertDialog.show(
      context,
      assetImagepath: AnimatedImage.confirm,
      buttonsColor: Colors.green,
      title: AlertTitleText("Konfirmasi"),
      content: AlertContentText("Apakah kamu ingin menambahkan data?"),
      onConfirmButtonPressed: (ctx) {
        widget.onDataSubmit(
          summaryController.text,
          pengalamanController.text,
        );

        Navigator.pop(context);

        CherryToast.success(
          title: const Text("Berhasil menambahkan data!"),
        ).show(context);
      },
    );
  }

  // KONFIRMASI DELETE
  void _confirmDelete() {
    SimpleAlertDialog.show(
      context,
      assetImagepath: AnimatedImage.warning,
      buttonsColor: Colors.red,
      title: AlertTitleText("Apakah kamu yakin?"),
      content: AlertContentText("Data akan dihapus"),
      onConfirmButtonPressed: (ctx) {
        summaryController.clear();
        pengalamanController.clear();

        Navigator.pop(context);

        CherryToast.success(
          title: const Text("Data berhasil dihapus"),
        ).show(context);
      },
    );
  }

  // ALERT BIASA
  void _showDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Info"),
        content: const Text("Ini contoh AlertDialog biasa"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Beranda", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Input Data Profile",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // INPUT SUMMARY
            TextField(
              controller: summaryController,
              decoration: InputDecoration(
                labelText: "Summary",
                prefixIcon: const Icon(Icons.description),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              maxLines: 3,
            ),

            const SizedBox(height: 20),

            // INPUT PENGALAMAN
            TextField(
              controller: pengalamanController,
              decoration: InputDecoration(
                labelText: "Pengalaman Kerja",
                prefixIcon: const Icon(Icons.work),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              maxLines: 3,
            ),

            const SizedBox(height: 30),

            // BUTTON SUBMIT
            ElevatedButton(
              onPressed: _confirmSubmit,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                "Submit",
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 10),

            // BUTTON DELETE
            ElevatedButton(
              onPressed: _confirmDelete,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                "Delete",
                style: TextStyle(color: Colors.white),
              ),
            ),

            const SizedBox(height: 10),

            // BUTTON ALERT
            ElevatedButton(
              onPressed: _showDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text(
                "Show Dialog",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}