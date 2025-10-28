import 'package:flutter/material.dart';

class AnalisisScreen extends StatefulWidget {
  @override
  _AnalisisScreenState createState() => _AnalisisScreenState();
}

class _AnalisisScreenState extends State<AnalisisScreen> {
  final _controller = TextEditingController();
  String? hasil;

  void _analisis() {
    setState(() {
      hasil = "Positif (0.82)"; // contoh hasil
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Analisis Sentimen")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: "Masukkan teks opini masyarakat...",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _analisis,
              child: Text("Analisis"),
            ),
            SizedBox(height: 16),
            if (hasil != null)
              Text("Hasil: $hasil",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
