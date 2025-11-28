import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  String treatmentType = 'Limpieza';
  String sessionsText = '';
  String resultText = '';

  final Map<String, double> _prices = {
    'Limpieza': 20.0,
    'Caries': 35.0,
    'Ortodoncia': 50.0,
    'Blanqueamiento': 40.0,
  };

  void calculateBudget() {
    final sessions = double.tryParse(sessionsText.replaceAll(',', '.')) ?? 0.0;

    if (sessions <= 0) {
      setState(() {
        resultText = 'Ingrese un número de sesiones válido';
      });
      return;
    }

    final double pricePerSession = _prices[treatmentType] ?? 0.0;
    final double totalCost = pricePerSession * sessions;

    setState(() {
      resultText =
        'Tratamiento: $treatmentType\n'
        'Costo por sesión: \$${pricePerSession.toStringAsFixed(2)}\n'
        'Número de sesiones: ${sessions.toStringAsFixed(0)}\n'
        'Total estimado: \$${totalCost.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Presupuesto de Tratamientos'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Cálculo de presupuesto de tratamiento',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
                  value: 'Caries',
                  child: Text('Caries'),
                ),
                DropdownMenuItem(
                  value: 'Ortodoncia',
                  child: Text('Ortodoncia'),
                ),
                DropdownMenuItem(
                  value: 'Blanqueamiento',
                  child: Text('Blanqueamiento'),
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
                labelText: 'Número de sesiones',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                sessionsText = value;
              },
            ),

            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: calculateBudget,
              child: const Text('Calcular'),
            ),

            const SizedBox(height: 16),
            Text(resultText),
          ],
        ),
      ),
    );
  }
}