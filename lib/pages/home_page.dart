import 'package:flutter/material.dart';
import 'ex1_gridview_page.dart';
import 'ex2_responsive_page.dart';
import 'ex3_constraints_page.dart';
import 'ex4_form_page.dart';
import 'ex5_fab_nav_page.dart';
import 'ex6_todo_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Exercícios Flutter")),
      body: ListView(
        children: [
          item(context, "Ex1 GridView", Ex1Grid()),
          item(context, "Ex2 Responsivo", Ex2Responsive()),
          item(context, "Ex3 Constraints", Ex3Constraints()),
          item(context, "Ex4 Form", Ex4Form()),
          item(context, "Ex5 FAB", Ex5Fab()),
          item(context, "Ex6 ToDo", Ex6Todo()),
        ],
      ),
    );
  }

  Widget item(BuildContext context, String titulo, Widget page) {
    return ListTile(
      title: Text(titulo),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }
}