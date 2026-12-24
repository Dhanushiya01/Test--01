import 'glossary_entry.dart';

class TopicDetailExtra {
  const TopicDetailExtra({
    required this.definitions,
    required this.provisions,
    required this.studentRights,
    required this.responsibilities,
    required this.takeaways,
  });

  final List<GlossaryEntry> definitions;
  final List<String> provisions;
  final List<String> studentRights;
  final List<String> responsibilities;
  final List<String> takeaways;
}
