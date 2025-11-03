// lib/screens/goal_selection_page.dart

import 'package:flutter/material.dart';
import 'package:hump/screens/main_screen.dart'; // Importa la pantalla principal del menú

class GoalSelectionPage extends StatelessWidget {
  const GoalSelectionPage({super.key});

  final List<String> goals = const [
    'Fortalecer la espalda',
    'Aliviar el dolor de espalda',
    'Corregir la postura',
    'Aumentar la flexibilidad',
    'No estoy seguro (Recomendación)',
  ];

  void _selectGoal(BuildContext context, String goal) {
    // Aquí puedes guardar la meta seleccionada en la memoria o base de datos.
    print('Meta seleccionada: $goal');

    // Navegar a la pantalla principal (MainScreen)
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const MainScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('¿Cuál es tu meta principal?'),
        automaticallyImplyLeading: false, // Quitar el botón de volver
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selecciona el objetivo que más te motive para personalizar tu plan de entrenamiento:',
              style: TextStyle(fontSize: 18, color: Colors.black87),
            ),
            const SizedBox(height: 20),
            
            Expanded(
              child: ListView.builder(
                itemCount: goals.length,
                itemBuilder: (context, index) {
                  final goal = goals[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                      leading: Icon(
                        index == 4 ? Icons.help_outline_rounded : Icons.check_circle_outline_rounded, 
                        color: Theme.of(context).colorScheme.primary
                      ),
                      title: Text(
                        goal,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                      onTap: () => _selectGoal(context, goal),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}