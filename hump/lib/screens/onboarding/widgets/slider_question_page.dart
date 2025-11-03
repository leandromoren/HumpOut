import 'package:flutter/material.dart';
import 'package:hump/models/onboarding_question.dart';

class SliderQuestionPage extends StatefulWidget {
  final OnboardingQuestion question;
  final dynamic initialValue;
  final Function(dynamic) onSubmitted;

  const SliderQuestionPage({
    super.key,
    required this.question,
    this.initialValue,
    required this.onSubmitted,
  });

  @override
  State<SliderQuestionPage> createState() => _SliderQuestionPageState();
}

class _SliderQuestionPageState extends State<SliderQuestionPage> {
  late double _currentValue;
  bool _isNumeric = false;

  @override
  void initState() {
    super.initState();
    // Determinar si es numérico: tiene exactamente 3 elementos [min, max, inicial]
    _isNumeric = widget.question.options.length == 3 && 
                 widget.question.options.every((e) => e is num);
    
    if (widget.initialValue != null) {
      if (widget.initialValue is num) {
        _currentValue = widget.initialValue.toDouble();
      } else if (widget.initialValue is String && !_isNumeric) {
        // Si el valor inicial es una etiqueta, encontrar su índice
        final index = widget.question.options.indexOf(widget.initialValue);
        _currentValue = index >= 0 ? index.toDouble() : 0.0;
      } else {
        _currentValue = 0.0;
      }
    } else if (_isNumeric) {
      // Para sliders numéricos: options = [min, max, valorInicial]
      // Asegurar que el valor inicial esté dentro del rango [min, max]
      final min = (widget.question.options[0] as num).toDouble();
      final max = (widget.question.options[1] as num).toDouble();
      final initial = (widget.question.options[2] as num).toDouble();
      _currentValue = initial.clamp(min, max);
    } else if (!_isNumeric && widget.question.options.isNotEmpty) {
      // Para sliders con etiquetas: empezar en la primera opción (más seguro)
      _currentValue = 0.0;
    } else {
      _currentValue = 0.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final double min;
    final double max;
    final int divisions;
    final String displayValue;
    
    if (_isNumeric) {
      // Slider numérico: options = [min, max, inicial]
      min = (widget.question.options[0] as num).toDouble();
      max = (widget.question.options[1] as num).toDouble();
      divisions = (max - min).toInt();
      // Asegurar que el valor esté dentro del rango
      final safeValue = _currentValue.clamp(min, max);
      displayValue = safeValue.toStringAsFixed(0);
    } else {
      // Slider con etiquetas: options = ['Opción1', 'Opción2', ...]
      min = 0.0;
      max = (widget.question.options.length - 1).toDouble();
      divisions = widget.question.options.length - 1;
      
      // Asegurar que el índice esté dentro del rango válido
      final safeIndex = _currentValue.toInt().clamp(0, widget.question.options.length - 1);
      displayValue = widget.question.options[safeIndex].toString();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.question.question,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 60),
        
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              displayValue,
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        
        const SizedBox(height: 40),
        
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: Theme.of(context).primaryColor,
            inactiveTrackColor: Colors.grey[300],
            thumbColor: Theme.of(context).primaryColor,
            overlayColor: Theme.of(context).primaryColor.withOpacity(0.2),
            trackHeight: 8,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 14),
          ),
          child: Slider(
            value: _currentValue,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: (value) {
              setState(() {
                _currentValue = value;
              });
            },
          ),
        ),
        
        if (!_isNumeric)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.question.options.first.toString(),
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                Text(
                  widget.question.options.last.toString(),
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
        
        const Spacer(),
        
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              // Determinar el valor a enviar según el tipo de slider
              final dynamic valueToSubmit;
              if (_isNumeric) {
                valueToSubmit = _currentValue.toInt();
              } else {
                // Asegurar índice válido antes de acceder
                final safeIndex = _currentValue.toInt().clamp(0, widget.question.options.length - 1);
                valueToSubmit = widget.question.options[safeIndex];
              }
              widget.onSubmitted(valueToSubmit);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: const Text(
              'Continuar',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}