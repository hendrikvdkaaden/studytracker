import 'package:flutter/material.dart';
import '../models/goal.dart';
import 'l10n_extension.dart';

/// Icon, colour and label for each [GoalType], in one place so every screen
/// shows a type the same way.
class GoalTypeHelper {
  static IconData getIconForType(GoalType type) {
    switch (type) {
      case GoalType.exam:
        return Icons.school;
      case GoalType.test:
        return Icons.quiz;
      case GoalType.assignment:
        return Icons.assignment;
      case GoalType.presentation:
        return Icons.present_to_all;
      case GoalType.project:
        return Icons.work;
      case GoalType.paper:
        return Icons.description;
      case GoalType.quiz:
        return Icons.question_answer;
      case GoalType.other:
        return Icons.more_horiz;
    }
  }

  /// Base colour for a goal type. A MaterialColor, so callers can pick a
  /// shade for the light and dark variants of a card.
  static MaterialColor getColor(GoalType type) {
    switch (type) {
      case GoalType.exam:
        return Colors.deepPurple;
      case GoalType.test:
        return Colors.teal;
      case GoalType.assignment:
        return Colors.indigo;
      case GoalType.presentation:
        return Colors.orange;
      case GoalType.project:
        return Colors.purple;
      case GoalType.paper:
        return Colors.cyan;
      case GoalType.quiz:
        return Colors.pink;
      case GoalType.other:
        return Colors.grey;
    }
  }

  static String getLocalizedLabel(BuildContext context, GoalType type) {
    final l10n = context.l10n;
    switch (type) {
      case GoalType.exam:
        return l10n.goalTypeExam;
      case GoalType.test:
        return l10n.goalTypeTest;
      case GoalType.assignment:
        return l10n.goalTypeAssignment;
      case GoalType.presentation:
        return l10n.goalTypePresentation;
      case GoalType.project:
        return l10n.goalTypeProject;
      case GoalType.paper:
        return l10n.goalTypePaper;
      case GoalType.quiz:
        return l10n.goalTypeQuiz;
      case GoalType.other:
        return l10n.goalTypeOther;
    }
  }
}
