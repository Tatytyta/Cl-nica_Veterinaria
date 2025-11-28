import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AgendaScreen extends StatefulWidget {
  const AgendaScreen({super.key});

  @override
  State<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends State<AgendaScreen> {
  final List<String> _days = ['Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes'];
  final Map<String, String> _dayData = {
    'Lunes': '',
    'Martes': '',
    'Miércoles': '',
    'Jueves': '',
    'Viernes': '',
  };
  String resultText = '';

  void calculateSummary() {
    int total = 0;
    int daysWithData = 0;

    for (var entry in _dayData.entries) {
      final value = double.tryParse(entry.value.replaceAll(',', '.')) ?? 0.0;
      if (value > 0) {
        total += value.toInt();
        daysWithData++;
      }
    }

    if (daysWithData == 0) {
      setState(() {
        resultText = 'Ingrese al menos un día con citas';
      });
      return;
    }

    double average = total / daysWithData;

    setState(() {
      resultText =
        'Total de citas en la semana: $total\n'
        'Días con citas: $daysWithData\n'
        'Promedio diario: ${average.toStringAsFixed(1)} citas';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Agenda Semanal'),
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
              const Text(
                'Ingrese cantidad de citas por día',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              
              ...List.generate(5, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: _days[index],
                      border: const OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (value) {
                      _dayData[_days[index]] = value;
                    },
                  ),
                );
              }),
              
              ElevatedButton(
                onPressed: calculateSummary,
                child: const Text('Calcular'),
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