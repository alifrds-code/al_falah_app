import 'package:flutter/material.dart';
import 'package:al_falah_app/extensions/navigator.dart';
import 'form_jamaah.dart';

class KelolaJamaah extends StatelessWidget {
  const KelolaJamaah({super.key});

  @override
  Widget build(BuildContext context) {
    final dummy = ["Ahmad", "Budi", "Siti"];

    return Scaffold(
      appBar: AppBar(title: const Text("Data Jamaah")),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push(const FormJamaah());
        },

        child: const Icon(Icons.add),
      ),

      body: ListView.builder(
        itemCount: dummy.length,

        itemBuilder: (context, index) {
          final item = dummy[index];

          return ListTile(
            title: Text(item),

            subtitle: const Text("MT Samawa"),

            trailing: const Icon(Icons.arrow_forward_ios),

            onTap: () {
              context.push(const FormJamaah());
            },
          );
        },
      ),
    );
  }
}
