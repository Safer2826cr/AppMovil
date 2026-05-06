import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registro")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(decoration: InputDecoration(labelText: "Nombre")),
              TextFormField(
                decoration: InputDecoration(labelText: "Email"),
                validator: (value) => value!.contains('@') ? null : "Email inválido",
              ),
              TextFormField(
                controller: _passController,
                decoration: InputDecoration(labelText: "Contraseña"),
                obscureText: true,
                validator: (value) => value!.length < 6 ? "Mínimo 6 caracteres" : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: "Confirmar Contraseña"),
                obscureText: true,
                validator: (value) => value != _passController.text ? "Las contraseñas no coinciden" : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) Navigator.pop(context);
                },
                child: Text("Registrarse"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}