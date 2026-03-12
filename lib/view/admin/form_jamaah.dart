import 'package:flutter/material.dart';

class FormJamaah extends StatelessWidget {
  const FormJamaah({super.key});

  @override
  Widget build(BuildContext context) {
    final namaController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Form Jamaah")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: "Nama Jamaah"),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField(
              items: const [
                DropdownMenuItem(value: 1, child: Text("MT Samawa")),
                DropdownMenuItem(value: 2, child: Text("MT Lansia")),
              ],

              onChanged: (value) {},

              decoration: const InputDecoration(labelText: "Pilih Kelas"),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  /// nanti simpan database
                },

                child: const Text("Simpan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
