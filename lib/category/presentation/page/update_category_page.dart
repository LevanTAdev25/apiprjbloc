import 'package:flutter/material.dart';

class UpdateCategoryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(title: const Text("Chinh sua ")),
      body: Row(
        children: [
          TextFormField(
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
          ),
          ElevatedButton(onPressed: () {}, child: const Text("Sua du lieu")),
        ],
      ),
    );
  }
}
