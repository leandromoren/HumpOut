import 'package:flutter/material.dart';
import 'package:hump/models/onboarding_question.dart';

class InputFieldPage extends StatefulWidget {
  final OnboardingQuestion question;
  final String? initialValue;
  final Function(String) onSubmitted;

  const InputFieldPage({
    super.key,
    required this.question,
    this.initialValue,
    required this.onSubmitted,
  });

  @override
  State<InputFieldPage> createState() => _InputFieldPageState();
}

class _InputFieldPageState extends State<InputFieldPage> {
  late TextEditingController _controller;
  final _formKey = GlobalKey<FormState>();
  
  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: '');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String? _validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return 'Por favor ingresa un valor';
    }
    
    final numValue = int.tryParse(value);
    if (numValue == null) {
      return 'Ingresa un número válido';
    }
    
    final inputType = widget.question.options.isNotEmpty 
        ? widget.question.options[0] 
        : '';
    
    if (inputType == 'age') {
      if (numValue < 10 || numValue > 100) {
        return 'Ingresa una edad entre 10 y 100';
      }
    } else if (inputType == 'weight') {
      if (numValue < 30 || numValue > 300) {
        return 'Ingresa un peso entre 30 y 300 kg';
      }
    }
    
    return null;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onSubmitted(_controller.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final inputType = widget.question.options.isNotEmpty 
        ? widget.question.options[0] 
        : '';
    
    final String hintText;
    final IconData icon;
    final String unit;
    
    if (inputType == 'age') {
      hintText = 'Ej: 25';
      icon = Icons.cake_outlined;
      unit = 'años';
    } else if (inputType == 'weight') {
      hintText = 'Ej: 70';
      icon = Icons.monitor_weight_outlined;
      unit = 'kg';
    } else {
      hintText = 'Ingresa un valor';
      icon = Icons.edit_outlined;
      unit = '';
    }

    return Form(
      key: _formKey,
      child: Column(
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
          const SizedBox(height: 12),
          Text(
            'Ingresa tu información',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
          const SizedBox(height: 60),
          
          // Campo de entrada grande y destacado
          Center(
            child: Container(
              width: 200,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Theme.of(context).primaryColor.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    icon,
                    size: 48,
                    color: Theme.of(context).primaryColor,
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: hintText,
                      hintStyle: TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[300],
                      ),
                    ),
                    validator: _validateInput,
                    onFieldSubmitted: (_) => _submit(),
                  ),
                  if (unit.isNotEmpty)
                    Text(
                      unit,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[600],
                      ),
                    ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Mensaje de validación o ayuda
          if (_controller.text.isNotEmpty)
            Center(
              child: Text(
                inputType == 'age' 
                    ? 'Rango válido: 10-100 años'
                    : 'Rango válido: 30-300 kg',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
            ),
          
          const Spacer(),
          
          // Botón de continuar
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: _submit,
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
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}