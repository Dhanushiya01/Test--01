import 'package:flutter/material.dart';

import '../../data/official_legal_sources.dart';

class StudentRightProvision {
  const StudentRightProvision({
    required this.label,
    required this.plainMeaning,
    required this.sourceIds,
  });

  final String label;
  final String plainMeaning;
  final List<String> sourceIds;
}

class StudentRight {
  const StudentRight({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.icon,
    required this.summary,
    required this.explanation,
    required this.keyPoints,
    required this.exampleTitle,
    required this.exampleBody,
    required this.rightsYouCanExpect,
    required this.responsibilities,
    required this.provisions,
    required this.grievancePath,
    required this.takeaways,
    required this.sourceIds,
  });

  final String id;
  final String title;
  final String shortTitle;
  final IconData icon;
  final String summary;
  final String explanation;
  final List<String> keyPoints;
  final String exampleTitle;
  final String exampleBody;
  final List<String> rightsYouCanExpect;
  final List<String> responsibilities;
  final List<StudentRightProvision> provisions;
  final List<String> grievancePath;
  final List<String> takeaways;
  final List<String> sourceIds;

  List<OfficialLegalSource> get sources => sourceIds
      .map((id) => OfficialLegalSources.byId[id])
      .whereType<OfficialLegalSource>()
      .whereType<OfficialLegalSource>()
      .toList(growable: false);
}
