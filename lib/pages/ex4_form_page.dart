import 'package:flutter/material.dart';

class Ex4Form extends StatefulWidget {
  @override
  State<Ex4Form> createState() => _Ex4FormState();
}

class _Ex4FormState extends State<Ex4Form> {
  final _formKey = GlobalKey<FormState>();
  String nome = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Form")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: "Nome"),
                onSaved: (v) => nome = v!,
                validator: (v) =>
                    v!.isEmpty ? "Digite algo" : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text("Enviar"),
                onPressed: () {
                  _formKey.currentState!.save();
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Nome: $nome")),
                    );
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}