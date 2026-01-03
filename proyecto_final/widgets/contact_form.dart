import 'package:flutter/material.dart';

class ContactForm extends StatefulWidget {
  @override
  _ContactFormState createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String email = '';
  String phone = '';
  String message = '';
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: ListView(
          children: [
            TextFormField(
              decoration: InputDecoration(labelText: "Nombre"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Por favor, ingresa un nombre';
                }
                return null;
              },
              onSaved: (value) => name = value ?? '',
            ),
            TextFormField(
              decoration: InputDecoration(labelText: "Correo Electrónico"),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || !value.contains('@')) {
                  return 'Por favor, ingresa un correo válido';
                }
                return null;
              },
              onSaved: (value) => email = value ?? '',
            ),
            TextFormField(
              decoration: InputDecoration(labelText: "Teléfono"),
              keyboardType: TextInputType.phone,
              onSaved: (value) => phone = value ?? '',
            ),
            TextFormField(
              decoration: InputDecoration(labelText: "Mensaje"),
              onSaved: (value) => message = value ?? '',
            ),
            ElevatedButton(
              onPressed: () async {
                final pickedDate = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (pickedDate != null) {
                  setState(() => selectedDate = pickedDate);
                }
              },
              child: Text("Seleccionar Fecha"),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  _formKey.currentState!.save();
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text("Información de Contacto"),
                      content: Text(
                        "Nombre: $name\nCorreo: $email\nTeléfono: $phone\nMensaje: $message\nFecha: ${selectedDate.toLocal()}",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text("Cerrar"),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: Text("Enviar"),
            ),
          ],
        ),
      ),
    );
  }
}