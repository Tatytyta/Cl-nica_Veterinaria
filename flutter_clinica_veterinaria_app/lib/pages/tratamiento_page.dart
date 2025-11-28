import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TreatmentItem {
  final String patient;
  final String treatment;
  final double cost;

  TreatmentItem(this.patient, this.treatment, this.cost);
}

class TreatmentsListScreen extends StatefulWidget {
  const TreatmentsListScreen({super.key});

  @override
  State<TreatmentsListScreen> createState() => _TreatmentsListScreenState();
}

class _TreatmentsListScreenState extends State<TreatmentsListScreen> {
  final List<TreatmentItem> _treatmentsList = [];
  
  String patientText = '';
  String treatmentText = '';
  String costText = '';
  String billingResult = '';

  void addTreatment() {
    final cost = double.tryParse(costText.replaceAll(',', '.')) ?? 0.0;

    if (patientText.isEmpty || treatmentText.isEmpty || cost <= 0) {
      setState(() {
        billingResult = 'Complete todos los campos correctamente';
      });
      return;
    }

    setState(() {
      _treatmentsList.add(TreatmentItem(
        patientText,
        treatmentText,
        cost,
      ));
      // Limpiar campos
      patientText = '';
      treatmentText = '';
      costText = '';
      billingResult = 'Tratamiento agregado exitosamente';
    });
  }

  void calculateBilling() {
    if (_treatmentsList.isEmpty) {
      setState(() {
        billingResult = 'No hay tratamientos registrados';
      });
      return;
    }

    double total = 0;
    for (var item in _treatmentsList) {
      total += item.cost;
    }
    
    double average = total / _treatmentsList.length;

    setState(() {
      billingResult =
        'Tratamientos registrados: ${_treatmentsList.length}\n'
        'Total facturado: \$${total.toStringAsFixed(2)}\n'
        'Promedio por tratamiento: \$${average.toStringAsFixed(2)}';
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tratamientos del Día'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Registrar nuevo tratamiento',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Nombre del Paciente',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    patientText = value;
                  },
                ),
                const SizedBox(height: 12),

                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Tipo de Tratamiento',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    treatmentText = value;
                  },
                ),
                const SizedBox(height: 12),

                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Costo (\$)',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    costText = value;
                  },
                ),
                const SizedBox(height: 16),

                ElevatedButton(
                  onPressed: addTreatment,
                  child: const Text('Agregar Tratamiento'),
                ),
                const SizedBox(height: 16),

                Text(billingResult),
              ],
            ),
          ),
          
          const Divider(thickness: 2),
          
          Expanded(
            child: _treatmentsList.isEmpty
                ? const Center(
                    child: Text(
                      'No hay tratamientos registrados',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: _treatmentsList.length,
                    itemBuilder: (context, index) {
                      final item = _treatmentsList[index];
                      return ListTile(
                        leading: const Icon(Icons.medical_services, color: Colors.blue),
                        title: Text(item.patient),
                        subtitle: Text('${item.treatment} - \$${item.cost.toStringAsFixed(2)}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              _treatmentsList.removeAt(index);
                              billingResult = 'Tratamiento eliminado';
                            });
                          },
                        ),
                      );
                    },
                  ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: calculateBilling,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('Calcular Facturación Total'),
            ),
          ),
        ],
      ),
    );
  }
}