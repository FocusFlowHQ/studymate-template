import 'package:flutter/material.dart';

import '../model/subject_model.dart';
import 'grade_chip.dart';
import '../../../core/constants/app_config.dart';
import '../../../core/constants/app_strings.dart';

class SubjectCard extends StatelessWidget {
  final SubjectModel subject;
  final int index;
  final Function(double) onCreditChange;
  final Function(double) onGradeChange;
  final Function(String) onNameChange;
  final Function(String) onGradeSelect;
  final VoidCallback onDelete;

  const SubjectCard({
    super.key,
    required this.subject,
    required this.index,
    required this.onCreditChange,
    required this.onGradeChange,
    required this.onNameChange,
    required this.onGradeSelect,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final gradePoints = AppConfig.gradePoints;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            blurRadius: 12,
            offset: const Offset(0, 6),
            color: colorScheme.onSurface.withOpacity(0.05),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: colorScheme.primary.withOpacity(0.12),
                child: Text(
                  '${index + 1}',
                  style: TextStyle(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  subject.subjectName.isEmpty ? 'Subject ${index + 1}' : subject.subjectName,
                  style: TextStyle(
                    color: colorScheme.onSurface,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: onDelete,
                icon: Icon(
                  Icons.delete_outline,
                  color: colorScheme.onSurface.withOpacity(0.7),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextFormField(
            initialValue: subject.subjectName,
            decoration: InputDecoration(
              hintText: AppStrings.subjectName,
              border: const OutlineInputBorder(),
            ),
            onChanged: onNameChange,
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<double>(
            value: subject.credits,
            decoration: InputDecoration(
              labelText: AppStrings.credits,
              border: const OutlineInputBorder(),
            ),
            items: const <double>[
              1.0, 1.5, 2.0, 2.5, 3.0, 4.0, 5.0,
            ].map((double e) {
              return DropdownMenuItem<double>(
                value: e,
                child: Text(e.toString()),
              );
            }).toList(),
            onChanged: (double? value) {
              if (value != null) onCreditChange(value);
            },
          ),
          const SizedBox(height: 18),
          Text(
            AppStrings.grade,
            style: TextStyle(
              color: colorScheme.onSurface.withOpacity(0.7),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: AppConfig.gradeOrder.map((grade) {
                final gradePoint = gradePoints[grade] ?? 0.0;
                return GradeChip(
                  grade: grade,
                  selected: subject.gradePoint == gradePoint,
                  onTap: () {
                    onGradeSelect(grade);
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}