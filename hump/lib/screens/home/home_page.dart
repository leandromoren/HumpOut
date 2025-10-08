import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Datos simulados (reemplazarás esto con datos de tu lógica de estado)
  final double dailyProgress = 0.40; // 40% completado
  final String recommendedExercise = "Estiramiento de cuello y espalda";

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          // --- 1. BARRA DE PROGRESO EN LA PARTE SUPERIOR ---
          const Text(
            'Progreso Diario',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
          ),
          const SizedBox(height: 8),

          // Tarjeta para contener la barra de progreso
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Meta de Hoy',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      // Porcentaje de progreso
                      Text(
                        '${(dailyProgress * 100).toInt()}%',
                        style: TextStyle(
                          fontSize: 18, 
                          fontWeight: FontWeight.bold, 
                          color: primaryColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  
                  // Barra de Progreso Lineal
                  LinearProgressIndicator(
                    value: dailyProgress,
                    backgroundColor: primaryColor.withOpacity(0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(primaryColor),
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    dailyProgress < 1.0 
                      ? '¡Sigue así para completar tu objetivo!' 
                      : '¡Felicidades, objetivo diario completado!',
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),

          // --- Separador ---
          const SizedBox(height: 30),

          // --- 2. EJERCICIO RECOMENDADO ---
          const Text(
            'Recomendado para Empezar',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
          ),
          const SizedBox(height: 10),
          
          Card(
            elevation: 4,
            color: primaryColor, // Usamos el color primario para destacar la recomendación
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(15.0),
              leading: const Icon(
                Icons.fitness_center_rounded, 
                color: Colors.white, 
                size: 30
              ),
              title: Text(
                recommendedExercise,
                style: const TextStyle(
                  color: Colors.white, 
                  fontWeight: FontWeight.bold, 
                  fontSize: 18
                ),
              ),
              trailing: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.play_arrow_rounded, 
                  color: primaryColor
                ),
              ),
              onTap: () {
                // TODO: Navegar a la pantalla del ejercicio
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Iniciando: $recommendedExercise'))
                );
              },
            ),
          ),

          // --- ESPACIO PARA OTRAS SECCIONES (e.g., Stats, Tips) ---
          const SizedBox(height: 40),
          const Center(child: Text("Otras secciones del Dashboard irán aquí...")),
        ],
      ),
    );
  }
}