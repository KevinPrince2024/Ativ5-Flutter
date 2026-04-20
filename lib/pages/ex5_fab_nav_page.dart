import 'package:flutter/material.dart';

class Ex5Fab extends StatefulWidget {
  @override
  State<Ex5Fab> createState() => _Ex5FabState();
}

class _Ex5FabState extends State<Ex5Fab> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("FAB")),
      body: Center(child: Text("Página $index")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: Icon(Icons.home),
              onPressed: () => setState(() => index = 0),
            ),
            IconButton(
              icon: Icon(Icons.person),
              onPressed: () => setState(() => index = 1),
            ),
          ],
        ),
      ),
    );
  }
}