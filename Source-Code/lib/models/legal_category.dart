import 'package:flutter/material.dart';

class LegalCategory {
  const LegalCategory({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.topicIds,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final List<String> topicIds;
}
