import 'package:flutter/material.dart';

class Ex3Constraints extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Constraints")),
      body: Column(
        children: [
          Text("Lista com altura controlada"),
          Expanded(
            child: ListView.builder(
              itemCount: 20,
              itemBuilder: (_, i) => ListTile(title: Text("Item $i")),
            ),
          ),
        ],
      ),
    );
  }
}