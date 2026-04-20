import 'package:flutter/material.dart';

class Ex1Grid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("GridView")),
      body: GridView.builder(
        itemCount: 6,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemBuilder: (_, i) {
  return Image.network(
    "https://picsum.photos/200?random=$i",
    fit: BoxFit.cover,
  );
},
      ),
    );
  }
}