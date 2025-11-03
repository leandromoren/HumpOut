import 'package:hump/models/onboarding_question.dart';
import 'package:hump/screens/onboarding/onboarding_flow_screen.dart';

final List<OnboardingQuestion> onboardingQuestions = [
  OnboardingQuestion(
    title: 'INFORMACIÓN BÁSICA',
    subtitle: '1/10',
    type: QuestionType.SELECTION_GRID,
    question: '¿Cuál es tu sexo?',
    imagePath: 'assets/images/exercises/women/exercise1.png',
    options: ['Masculino', 'Femenino', 'Otro'],
  ),
  OnboardingQuestion(
    title: 'META PRINCIPAL',
    subtitle: '2/10',
    question: '¿Cuál es tu principal objetivo con PostureTrack?',
    type: QuestionType.SINGLE_CHOICE,
    imagePath: 'assets/images/activity_level.png',
    options: const [
      'Corregir la postura',
      'Aliviar el dolor de espalda',
      'Fortalecer la espalda',
      'Aumentar la flexibilidad',
      'No estoy seguro (Quiero recomendación)',
    ],
  ),
  OnboardingQuestion(
    title: 'HÁBITOS',
    subtitle: '3/10',
    question: '¿Qué tan activo/a eres?',
    imagePath: 'assets/images/focus_area.png',
    type: QuestionType.SLIDER,
    options: const ['Sedentario', 'Moderado', 'Activo', 'Deportista'],
  ),
  OnboardingQuestion(
    title: 'INFORMACIÓN PERSONAL',
    subtitle: '4/11',
    question: '¿Cuál es tu edad?',
    imagePath: 'assets/images/age.png',
    type: QuestionType.INPUT_FIELD,
    options: const ['age'],
  ),
  OnboardingQuestion(
    title: 'INFORMACIÓN PERSONAL',
    subtitle: '5/11',
    question: '¿Cuál es tu peso? (kg)',
    imagePath: 'assets/images/weight.png',
    type: QuestionType.INPUT_FIELD,
    options: const ['weight'],
  ),
  OnboardingQuestion(
    title: 'HÁBITOS',
    subtitle: '6/11',
    question: '¿Con qué frecuencia haces ejercicio a la semana?',
    imagePath: 'assets/images/focus_area.png',
    type: QuestionType.SLIDER,
    options: const [
      'Nunca',
      '1-2 veces por semana',
      '3-5 veces por semana',
      'Todos los días',
    ],
  ),
  OnboardingQuestion(
    title: 'HÁBITOS',
    subtitle: '7/11',
    question: '¿Tienes molestias en la espalda, cuello o hombros durante el día?',
    imagePath: 'assets/images/focus_area.png',
    type: QuestionType.SLIDER,
    options: const [
      'Nunca',
      'Rara vez',
      'A veces',
      'Frecuentemente',
      'Siempre',
    ],
  ),
  OnboardingQuestion(
    title: 'HÁBITOS',
    subtitle: '8/11',
    question: '¿En qué parte del cuerpo sientes más tensión o dolor?',
    imagePath: 'assets/images/focus_area.png',
    type: QuestionType.SLIDER,
    options: const [
      'Cuello',
      'Hombros',
      'Espalda superior',
      'Espalda baja',
      'Otra'
    ],
  ),
  OnboardingQuestion(
    title: 'HÁBITOS',
    subtitle: '9/11',
    question: '¿Cuántas horas al día pasas sentado/a frente a una pantalla?',
    imagePath: 'assets/images/focus_area.png',
    type: QuestionType.SLIDER,
    options: const [
      'Menos de 2 horas',
      '2-4 horas',
      '4-6 horas',
      '6-8 horas',
      'Más de 8 horas'
    ],
  ),
  OnboardingQuestion(
    title: 'HÁBITOS',
    subtitle: '10/11',
    question: '¿Con qué frecuencia tomas descansos para estirarte durante el día?',
    imagePath: 'assets/images/focus_area.png',
    type: QuestionType.SLIDER,
    options: const [
      'Nunca',
      'Rara vez',
      'A veces',
      'Frecuentemente',
      'Siempre'
    ],
  ),
  OnboardingQuestion(
    title: 'HÁBITOS',
    subtitle: '11/11',
    question: '¿Tienes alguna lesión o condición médica relevante?',
    imagePath: 'assets/images/focus_area.png',
    type: QuestionType.SLIDER,
    options: const ['Sí', 'No'],
  ),
];