import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music Player UI',
      theme: ThemeData.dark(), // Menggunakan tema gelap
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Sedang memutar'),
          centerTitle: true, // Judul di tengah AppBar
        ),
        body: Center(
          // Menempatkan Card di tengah layar
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  // Ikon Cover Album
                  const Icon(
                    Icons.album,
                    size: 75,
                    color: Colors.blueAccent,
                  ),
                  const SizedBox(width: 12), // Jarak tetap menggunakan SizedBox

                  // Informasi Lagu (Judul & Artis)
                  Expanded(
                    // Menggunakan Expanded untuk mengisi ruang yang tersedia
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Di sini ada judul lagu',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4), // Jarak kecil antar teks
                        Text(
                          'Di sini ada nama artis',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(), // Spacer untuk memberi jarak proporsional

                  // Tombol Like
                  IconButton(
                    icon: const Icon(Icons.favorite_border),
                    color: Colors.red,
                    onPressed: () {
                      // Aksi ketika tombol ditekan
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
