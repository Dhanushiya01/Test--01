import 'package:flutter/material.dart';

class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.sourceIds,
    this.topicId,
  });

  final String id;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final List<String> sourceIds;
  final String? topicId;
}

class QuizSet {
  const QuizSet({
    required this.id,
    required this.title,
    required this.description,
    required this.categoryLabel,
    required this.icon,
    required this.questions,
  });

  final String id;
  final String title;
  final String description;
  final String categoryLabel;
  final IconData icon;
  final List<QuizQuestion> questions;
}
