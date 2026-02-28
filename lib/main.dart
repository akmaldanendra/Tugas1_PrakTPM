import 'package:flutter/material.dart';
import 'asset.dart';

void main() {
  runApp(const MaterialApp(home: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    // 2.1 Buat object
    Asset mainChar = Asset('Akmal Danendra Maulana', 'Human', 123230135); 

    // 2.3 & 2.4 Ambil size dan kurangi 11
    int resultSize = mainChar.getSize() - 11;

    // 2.5 Handle Bos (Genap = true, Ganjil = false)
    String pertarungan = mainChar.handleBos('Rifki Indra Perwira', (mainChar.getSize() % 2 == 0));

    return Scaffold(
      appBar: AppBar(title: const Text('Tugas 1 Prak TPM')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('assets/foto_profil.jpg'),
          ),
            const SizedBox(height: 20),

            // 2.2 Cetak name dan type di layar
            Text("Nama: ${mainChar.name}", style: const TextStyle(fontSize: 20)),
            Text("Type: ${mainChar.type}"),
            Text("NIM (Size) = ${mainChar.getSize()}"),
            const Divider(),
            
            Text("${mainChar.getSize()} - 11 = $resultSize"),
            const SizedBox(height: 10),
            
            Text(pertarungan, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}