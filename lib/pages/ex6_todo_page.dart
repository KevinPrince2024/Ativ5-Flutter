import 'package:flutter/material.dart';

class Ex6Todo extends StatefulWidget {
  @override
  State<Ex6Todo> createState() => _Ex6TodoState();
}

class _Ex6TodoState extends State<Ex6Todo> {
  List<Map> tarefas = [
    {"titulo": "Estudar", "ok": false},
    {"titulo": "Trabalho", "ok": true},
  ];

  void abrirDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Info"),
        content: Text("Você está no App de Notas de Tarefas"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("ToDo")),
      body: ListView.builder(
        itemCount: tarefas.length,
        itemBuilder: (_, i) {
          return Card(
            child: CheckboxListTile(
              title: Text(tarefas[i]["titulo"]),
              value: tarefas[i]["ok"],
              onChanged: (v) {
                setState(() {
                  tarefas[i]["ok"] = v;
                });
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: abrirDialog,
        child: Icon(Icons.info),
      ),
    );
  }
}