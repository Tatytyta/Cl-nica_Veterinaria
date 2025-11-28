import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  String treatmentType = 'Limpieza';
  String nameText = '';
  String idText = '';
  String resultText = '';

  void registerPatient() {
    if (nameText.isEmpty || idText.isEmpty) {
      setState(() {
        resultText = 'Por favor complete todos los campos';
      });
      return;
    }

    setState(() {
      resultText =
        'Paciente registrado con éxito\n'
        'Nombre: $nameText\n'
        'Documento: $idText\n'
        'Tratamiento: $treatmentType';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Paciente'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Ícono de diente en la parte superior
              const Icon(
                Icons.medical_services,
                size: 80,
                color: Colors.blue,
              ),
              const SizedBox(height: 16),
              
              const Text(
                'Ingrese los datos del paciente',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              DropdownButton<String>(
              value: treatmentType,
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                  value: 'Limpieza',
                  child: Text('Limpieza'),
                ),
                DropdownMenuItem(
                  value: 'Ortodoncia',
                  child: Text('Ortodoncia'),
                ),
                DropdownMenuItem(
                  value: 'Endodoncia',
                  child: Text('Endodoncia'),
                ),
                DropdownMenuItem(
                  value: 'Estética',
                  child: Text('Estética'),
                ),
              ],
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  treatmentType = value;
                });
              },
            ),

            const SizedBox(height: 16),

            TextField(
              decoration: const InputDecoration(
                labelText: 'Nombre Completo',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                nameText = value;
              },
            ),

            const SizedBox(height: 16),

            TextField(
              decoration: const InputDecoration(
                labelText: 'Documento / Cédula',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                idText = value;
              },
            ),

            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: registerPatient,
              child: const Text('Registrar'),
            ),

            const SizedBox(height: 16),
            Text(resultText),
          ],
        ),
      ),
      ),
    );
  }
}
