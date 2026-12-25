import 'package:flutter/material.dart';

import '../../data/official_legal_sources.dart';

class ResponsibilityBasis {
  const ResponsibilityBasis({
    required this.label,
    required this.plainMeaning,
    required this.sourceIds,
  });

  final String label;
  final String plainMeaning;
  final List<String> sourceIds;
}

class StudentResponsibility {
  const StudentResponsibility({
    required this.id,
    required this.title,
    required this.shortTitle,
    required this.icon,
    required this.summary,
    required this.simpleDefinition,
    required this.explanation,
    required this.keyPoints,
    required this.exampleTitle,
    required this.exampleBody,
    required this.practicalSteps,
    required this.scopeAndLimits,
    required this.bases,
    required this.whereToSeekHelp,
    required this.takeaways,
    required this.sourceIds,
  });

  final String id;
  final String title;
  final String shortTitle;
  final IconData icon;
  final String summary;
  final String simpleDefinition;
  final String explanation;
  final List<String> keyPoints;
  final String exampleTitle;
  final String exampleBody;
  final List<String> practicalSteps;
  final List<String> scopeAndLimits;
  final List<ResponsibilityBasis> bases;
  final List<String> whereToSeekHelp;
  final List<String> takeaways;
  final List<String> sourceIds;

  List<OfficialLegalSource> get sources => sourceIds
      .map((id) => OfficialLegalSources.byId[id])
      .whereType<OfficialLegalSource>()
      .whereType<OfficialLegalSource>()
      .toList(growable: false);
}
