import 'package:flutter/material.dart';
import 'package:hump/data/onboarding_data.dart';
import 'package:hump/models/onboarding_question.dart';
import 'package:hump/screens/onboarding/widgets/input_field_page.dart';
import 'package:hump/screens/onboarding/widgets/selection_grid_page.dart';
import 'package:hump/screens/onboarding/widgets/single_choice_page.dart';
import 'package:hump/screens/onboarding/widgets/slider_question_page.dart';

class OnboardingFlowScreen extends StatefulWidget {
  const OnboardingFlowScreen({super.key});

  @override
  State<OnboardingFlowScreen> createState() => _OnboardingFlowScreenState();
}

class _OnboardingFlowScreenState extends State<OnboardingFlowScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<dynamic> _userAnswers = List.filled(onboardingQuestions.length, null);

  void _nextPage() {
    if (_currentPage < onboardingQuestions.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _finishOnboarding();
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
      );
    }
  }

  void _finishOnboarding() {
    // Aquí guardas las respuestas y navegas a la siguiente pantalla
    print('Respuestas del usuario: $_userAnswers');
    
    // Ejemplo: Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainScreen()));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('¡Onboarding completado!')),
    );
  }

  Widget _buildQuestionPage(OnboardingQuestion question) {
    switch (question.type) {
      case QuestionType.SELECTION_GRID:
        return SelectionGridPage(
          question: question,
          initialValue: _userAnswers[_currentPage] as String?,
          onOptionSelected: (value) {
            setState(() {
              _userAnswers[_currentPage] = value;
            });
            Future.delayed(const Duration(milliseconds: 300), _nextPage);
          },
        );

      case QuestionType.SINGLE_CHOICE:
        return SingleChoicePage(
          question: question,
          initialValue: _userAnswers[_currentPage] as String?,
          onSelected: (value) {
            setState(() {
              _userAnswers[_currentPage] = value;
            });
            Future.delayed(const Duration(milliseconds: 300), _nextPage);
          },
        );

      case QuestionType.INPUT_FIELD:
        return InputFieldPage(
          question: question,
          initialValue: _userAnswers[_currentPage]?.toString(),
          onSubmitted: (value) {
            setState(() {
              _userAnswers[_currentPage] = value;
            });
            _nextPage();
          },
        );

      case QuestionType.SLIDER:
        return SliderQuestionPage(
          question: question,
          initialValue: _userAnswers[_currentPage],
          onSubmitted: (value) {
            setState(() {
              _userAnswers[_currentPage] = value;
            });
            _nextPage();
          },
        );

      default:
        return const Center(child: Text('Tipo de pregunta no implementado'));
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final totalQuestions = onboardingQuestions.length;
    final currentStep = _currentPage + 1;
    final progress = currentStep / totalQuestions;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: _currentPage > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.black87),
                onPressed: _prevPage,
              )
            : null,
        actions: [
          TextButton(
            onPressed: _finishOnboarding,
            child: Text(
              'Saltar',
              style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Barra de progreso
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      onboardingQuestions[_currentPage].title,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      '$currentStep/$totalQuestions',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Theme.of(context).primaryColor,
                    ),
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
          
          // Contenido de las preguntas
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: totalQuestions,
              onPageChanged: (int page) {
                setState(() {
                  _currentPage = page;
                });
              },
              itemBuilder: (context, index) {
                final question = onboardingQuestions[index];
                return Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: _buildQuestionPage(question),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}