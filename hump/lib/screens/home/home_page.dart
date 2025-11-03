import 'package:flutter/material.dart';
import 'package:hump/screens/exercise_video_page.dart';
import 'package:hump/screens/routine_selection_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Datos simulados (reemplazarás esto con datos de tu lógica de estado)
  final double dailyProgress = 0.40; // 40% completado
  final String recommendedExercise = "Estiramiento de cuello y espalda";
  final String exerciseDescription =
      "Gira suavemente la cabeza hacia la derecha e inclínala hacia el hombro. Mantén por 15 segundos y luego repite hacia la izquierda. Para la espalda, realiza un estiramiento de gato-camello.";

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Progreso Diario',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87),
          ),
          const SizedBox(height: 8),

          // Tarjeta para contener la barra de progreso
          Card(
            elevation: 4,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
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
          const SizedBox(height: 30),
          const Text(
            'Recomendado para Empezar',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87),
          ),
          const SizedBox(height: 10),
          Card(
            elevation: 4,
            color:
                primaryColor, 
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(15.0),
              leading: const Icon(Icons.fitness_center_rounded,
                  color: Colors.white, size: 30),
              title: Text(
                recommendedExercise,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
              ),
              trailing: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.play_arrow_rounded, color: primaryColor),
              ),
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ExerciseVideoPage(
                            videoAssetPath:
                                'assets/videos/EstiramientoDeCuelloYEspalda.mp4',
                            exerciseName: "Estiramiento de Cuello y Espalda",
                            explanation: exerciseDescription)));
              },
            ),
          ),
          const SizedBox(height: 40),
          const Text(
            'Otras opciones',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87),
          ),
          const SizedBox(height: 10),
          Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              child: ListTile(
                leading: Icon(Icons.list_alt_rounded, color: primaryColor),
                title: const Text(
                  'Personalizar y Elegir Rutinas',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                    'Ver rutinas de 10 min, 30 min o crear la tuya.'),
                trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const RoutineSelectionPage()));
                },
              )),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
