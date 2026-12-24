import 'package:flutter/material.dart';

enum TopicCategory {
  studentRights,
  fundamentalRights,
  responsibilities,
  legalConcepts,
}

extension TopicCategoryX on TopicCategory {
  String get label => switch (this) {
        TopicCategory.studentRights => 'Student Rights',
        TopicCategory.fundamentalRights => 'Fundamental Rights',
        TopicCategory.responsibilities => 'Responsibilities',
        TopicCategory.legalConcepts => 'Legal Concepts',
      };

  String get tagline => switch (this) {
        TopicCategory.studentRights =>
          'Protections that apply to you at school and online',
        TopicCategory.fundamentalRights =>
          'Core rights recognised for every person',
        TopicCategory.responsibilities =>
          'Duties that help rights work for everyone',
        TopicCategory.legalConcepts =>
          'Everyday legal ideas explained in plain language',
      };

  IconData get icon => switch (this) {
        TopicCategory.studentRights => Icons.badge_outlined,
        TopicCategory.fundamentalRights => Icons.privacy_tip_outlined,
        TopicCategory.responsibilities => Icons.volunteer_activism_outlined,
        TopicCategory.legalConcepts => Icons.balance_outlined,
      };
}

class Topic {
  const Topic({
    required this.id,
    required this.category,
    required this.title,
    required this.summary,
    required this.explanation,
    required this.keyPoints,
    required this.exampleTitle,
    required this.exampleBody,
    required this.relatedTerms,
    required this.readingMinutes,
  });

  final String id;
  final TopicCategory category;
  final String title;
  final String summary;
  final String explanation;
  final List<String> keyPoints;
  final String exampleTitle;
  final String exampleBody;
  final List<String> relatedTerms;
  final int readingMinutes;
}
