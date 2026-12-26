import 'package:flutter/material.dart';

import '../data/learning_prompts.dart';
import '../data/legal_content.dart';
import '../models/topic.dart';

class LearningPromptsScreen extends StatelessWidget {
  const LearningPromptsScreen({
    super.key,
    required this.completedPromptIds,
    required this.onOpenTopic,
    required this.onCompletePrompt,
  });

  final Set<String> completedPromptIds;
  final ValueChanged<Topic> onOpenTopic;
  final ValueChanged<String> onCompletePrompt;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final completedCount = LearningPrompts.all
        .where((item) => completedPromptIds.contains(item.id))
        .length;

    return Scaffold(
      appBar: AppBar(title: const Text('20 Learning Prompts')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          Card(
            color: colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$completedCount of 20 prompts explored',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: completedCount / LearningPrompts.all.length,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(8),
                    color: colorScheme.primary,
                    backgroundColor: colorScheme.surfaceContainerHighest,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          for (final item in LearningPrompts.all)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: CircleAvatar(
                  backgroundColor: completedPromptIds.contains(item.id)
                      ? colorScheme.primary
                      : colorScheme.surfaceContainerHigh,
                  foregroundColor: completedPromptIds.contains(item.id)
                      ? colorScheme.onPrimary
                      : colorScheme.onSurface,
                  child: Icon(
                    completedPromptIds.contains(item.id)
                        ? Icons.check
                        : Icons.lightbulb_outline,
                  ),
                ),
                title: Text(item.title),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(item.prompt),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  onCompletePrompt(item.id);
                  final topic = item.topicId.isEmpty
                      ? null
                      : LegalContent.byId(item.topicId);
                  if (topic != null) onOpenTopic(topic);
                },
              ),
            ),
        ],
      ),
    );
  }
}
