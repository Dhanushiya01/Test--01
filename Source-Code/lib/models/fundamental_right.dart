import 'package:flutter/material.dart';

import '../../data/official_legal_sources.dart';

class FundamentalRightCitation {
  const FundamentalRightCitation({
    required this.label,
    required this.plainMeaning,
    required this.sourceIds,
  });

  final String label;
  final String plainMeaning;
  final List<String> sourceIds;
}

class FundamentalRight {
  const FundamentalRight({
    required this.id,
    required this.article,
    required this.title,
    required this.shortTitle,
    required this.group,
    required this.icon,
    required this.summary,
    required this.simpleDefinition,
    required this.explanation,
    required this.appliesTo,
    required this.againstWhom,
    required this.keyPoints,
    required this.exampleTitle,
    required this.exampleBody,
    required this.limitsAndExceptions,
    required this.citations,
    required this.takeaways,
    required this.sourceIds,
  });

  final String id;
  final String article;
  final String title;
  final String shortTitle;
  final String group;
  final IconData icon;
  final String summary;
  final String simpleDefinition;
  final String explanation;
  final String appliesTo;
  final String againstWhom;
  final List<String> keyPoints;
  final String exampleTitle;
  final String exampleBody;
  final List<String> limitsAndExceptions;
  final List<FundamentalRightCitation> citations;
  final List<String> takeaways;
  final List<String> sourceIds;

  List<OfficialLegalSource> get sources => sourceIds
      .map((id) => OfficialLegalSources.byId[id])
      .whereType<OfficialLegalSource>()
      .whereType<OfficialLegalSource>()
      .toList(growable: false);
}
