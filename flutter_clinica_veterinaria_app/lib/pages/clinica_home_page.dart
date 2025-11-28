import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Clínica Odontológica')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Seleccione una opción:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () => context.go('/registro'),
              child: const Text('Registro de Paciente'),
            ),
            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () => context.go('/tratamiento'),
              child: const Text('Presupuesto de Tratamiento'),
            ),
            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () => context.go('/agenda'),
              child: const Text('Agenda de la Semana'),
            ),
            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () => context.go('/presupuesto'),
              child: const Text('Lista de Tratamientos del Día'),
            ),
          ],
        ),
      ),
    );
  }
}