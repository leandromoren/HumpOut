import 'package:flutter/material.dart';
import 'package:hump/models/onboarding_question.dart';

class SelectionGridPage extends StatelessWidget {
  final OnboardingQuestion question;
  final String? initialValue;
  final Function(String) onOptionSelected;

  const SelectionGridPage({
    super.key,
    required this.question,
    this.initialValue,
    required this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    final options = [
      {'label': 'Masculino', 'icon': Icons.male_rounded, 'color': Colors.blue},
      {'label': 'Femenino', 'icon': Icons.female_rounded, 'color': Colors.pink},
      {'label': 'Otro', 'icon': Icons.person_outline_rounded, 'color': Colors.purple},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          question.question,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Selecciona una opción',
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: ListView.builder(
            itemCount: options.length,
            itemBuilder: (context, index) {
              final option = options[index];
              final isSelected = initialValue == option['label'];
              
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: _buildOptionCard(
                  context,
                  label: option['label'] as String,
                  icon: option['icon'] as IconData,
                  color: option['color'] as Color,
                  isSelected: isSelected,
                  onTap: () => onOptionSelected(option['label'] as String),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildOptionCard(
    BuildContext context, {
    required String label,
    required IconData icon,
    required Color color,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.grey[50],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : Colors.grey[300]!,
            width: isSelected ? 2.5 : 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.2),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? color.withOpacity(0.2) : Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 28, color: isSelected ? color : Colors.grey[600]),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  color: isSelected ? color : Colors.black87,
                ),
              ),
            ),
            Icon(
              isSelected ? Icons.check_circle_rounded : Icons.circle_outlined,
              color: isSelected ? color : Colors.grey[400],
              size: 28,
            ),
          ],
        ),
      ),
    );
  }
}