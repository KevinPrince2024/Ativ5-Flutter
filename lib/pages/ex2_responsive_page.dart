import 'package:flutter/material.dart';

class Ex2Responsive extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Responsivo")),
      body: LayoutBuilder(
        builder: (context, size) {
          if (size.maxWidth < 500) {
            return ListView.builder(
              itemCount: 10,
              itemBuilder: (_, i) => ListTile(title: Text("Item $i")),
            );
          } else {
            return GridView.count(
              crossAxisCount: 3,
              children: List.generate(
                10,
                (i) => Card(
                  child: Center(child: Text("Item $i")),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}