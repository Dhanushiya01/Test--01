import 'package:flutter/material.dart';

import '../data/official_legal_sources.dart';
import '../data/quiz_bank.dart';
import '../models/learning_progress.dart';
import '../models/quiz_question.dart';
import '../widgets/section_header.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    this.progress = const LearningProgress(),
    this.onQuizCompleted,
  });

  final LearningProgress progress;
  final void Function(String quizId, int score, int total)? onQuizCompleted;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizAnswer {
  const _QuizAnswer({
    required this.question,
    required this.selectedIndex,
    required this.isCorrect,
  });

  final QuizQuestion question;
  final int selectedIndex;
  final bool isCorrect;
}

class _QuizScreenState extends State<QuizScreen> {
  QuizSet? _activeQuiz;
  int _questionIndex = 0;
  int? _selectedIndex;
  int _score = 0;
  bool _completed = false;
  final List<_QuizAnswer> _answers = <_QuizAnswer>[];

  QuizQuestion? get _currentQuestion => _activeQuiz == null
      ? null
      : _activeQuiz!.questions[_questionIndex];

  void _startQuiz(QuizSet quiz) {
    setState(() {
      _activeQuiz = quiz;
      _questionIndex = 0;
      _selectedIndex = null;
      _score = 0;
      _completed = false;
      _answers.clear();
    });
  }

  void _selectOption(int index) {
    final question = _currentQuestion;
    if (question == null || _selectedIndex != null) return;
    final correct = index == question.correctIndex;
    setState(() {
      _selectedIndex = index;
      if (correct) _score++;
      _answers.add(_QuizAnswer(
        question: question,
        selectedIndex: index,
        isCorrect: correct,
      ));
    });
  }

  void _nextQuestion() {
    final quiz = _activeQuiz;
    if (quiz == null || _selectedIndex == null) return;
    if (_questionIndex + 1 >= quiz.questions.length) {
      setState(() => _completed = true);
      widget.onQuizCompleted?.call(quiz.id, _score, quiz.questions.length);
      return;
    }
    setState(() {
      _questionIndex++;
      _selectedIndex = null;
    });
  }

  void _backToOverview() => setState(() {
        _activeQuiz = null;
        _completed = false;
        _selectedIndex = null;
      });

  @override
  Widget build(BuildContext context) {
    final quiz = _activeQuiz;
    if (quiz == null) return _buildOverview(context);
    if (_completed) return _buildCompletion(context, quiz);
    return _buildQuestion(context, quiz);
  }

  Widget _buildOverview(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final totalAttempts = widget.progress.quizResults.length;

    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          title: Text('Quiz'),
          pinned: true,
          scrolledUnderElevation: 1,
        ),
        SliverToBoxAdapter(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.quiz_outlined,
                                    color: colorScheme.primary),
                                const SizedBox(width: 8),
                                Text('Check what you know',
                                    style: textTheme.titleLarge),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${QuizBank.all.length} short quizzes • '
                              '${QuizBank.totalQuestions} multiple-choice '
                              'questions with instant explanations. Scores are '
                              'saved on this device.',
                              style: textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            if (totalAttempts > 0) ...[
                              const SizedBox(height: 12),
                              Text(
                                'Completed attempts: $totalAttempts • Best overall: '
                                '${((widget.progress.bestQuizPercentage ?? 0) * 100).round()}%',
                                style: textTheme.labelLarge?.copyWith(
                                  color: colorScheme.primary,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const SectionHeader(
                      title: 'Choose a quiz',
                      subtitle: 'Four options per question, explanations included',
                    ),
                    const SizedBox(height: 12),
                    for (final set in QuizBank.all) ...[
                      _buildQuizCard(context, set),
                      const SizedBox(height: 10),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuizCard(BuildContext context, QuizSet set) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final best = widget.progress.bestQuizPercentageFor(set.id);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(set.icon, color: colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(child: Text(set.title, style: textTheme.titleMedium)),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              set.description,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  '${set.questions.length} questions',
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                FilledButton.tonal(
                  onPressed: () => _startQuiz(set),
                  child: const Text('Start quiz'),
                ),
              ],
            ),
            if (best != null) ...[
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: best,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 6),
              Text(
                'Best score: ${(best * 100).round()}%',
                style: textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(BuildContext context, QuizSet quiz) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final question = quiz.questions[_questionIndex];
    final answered = _selectedIndex != null;
    final total = quiz.questions.length;
    final progressValue =
        (_questionIndex + (answered ? 1 : 0)) / total;

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: Text(quiz.title),
          pinned: true,
          scrolledUnderElevation: 1,
          leading: IconButton(
            tooltip: 'Leave quiz',
            icon: const Icon(Icons.close),
            onPressed: _backToOverview,
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(4),
            child: LinearProgressIndicator(value: progressValue),
          ),
        ),
        SliverToBoxAdapter(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Question ${_questionIndex + 1} of $total',
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(question.prompt, style: textTheme.titleLarge),
                    const SizedBox(height: 20),
                    for (var i = 0; i < question.options.length; i++) ...[
                      _buildOption(context, question, i, answered),
                      const SizedBox(height: 10),
                    ],
                    if (answered) ...[
                      const SizedBox(height: 12),
                      Card(
                        color: _selectedIndex == question.correctIndex
                            ? colorScheme.primaryContainer
                            : colorScheme.surfaceContainerLow,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    _selectedIndex == question.correctIndex
                                        ? Icons.check_circle_outline
                                        : Icons.info_outline,
                                    color: colorScheme.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _selectedIndex == question.correctIndex
                                        ? 'Correct'
                                        : 'Not quite',
                                    style: textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(question.explanation,
                                  style: textTheme.bodyMedium),
                              const SizedBox(height: 10),
                              Text(
                                'Source: ' +
                                    question.sourceIds
                                        .map((id) =>
                                            OfficialLegalSources.byId[id]?.title ??
                                            id)
                                        .join(' • '),
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Align(
                        alignment: Alignment.centerRight,
                        child: FilledButton.icon(
                          onPressed: _nextQuestion,
                          icon: Icon(_questionIndex + 1 >= total
                              ? Icons.flag_outlined
                              : Icons.arrow_forward),
                          label: Text(_questionIndex + 1 >= total
                              ? 'Finish quiz'
                              : 'Next question'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOption(
    BuildContext context,
    QuizQuestion question,
    int index,
    bool answered,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final selected = _selectedIndex == index;
    final isCorrect = index == question.correctIndex;

    Color? tileColor;
    IconData? trailingIcon;
    if (answered && isCorrect) {
      tileColor = colorScheme.primaryContainer;
      trailingIcon = Icons.check_circle;
    } else if (answered && selected && !isCorrect) {
      tileColor = colorScheme.errorContainer;
      trailingIcon = Icons.cancel;
    }

    return Card(
      color: tileColor,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: answered ? null : () => _selectOption(index),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Radio<bool>(
                value: true,
                groupValue: selected,
                onChanged: answered ? null : (_) => _selectOption(index),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  question.options[index],
                  style: textTheme.bodyLarge,
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                Icon(trailingIcon, color: colorScheme.primary),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompletion(BuildContext context, QuizSet quiz) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final percentage = (_score / quiz.questions.length * 100).round();
    final message = percentage >= 80
        ? 'Excellent work — you have a strong grasp of these rules.'
        : percentage >= 50
            ? 'Good progress — review the explanations below and try again.'
            : 'Every attempt builds awareness — review the explanations and retake.';

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: const Text('Quiz complete'),
          pinned: true,
          scrolledUnderElevation: 1,
          automaticallyImplyLeading: false,
        ),
        SliverToBoxAdapter(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            Icon(Icons.emoji_events_outlined,
                                size: 48, color: colorScheme.primary),
                            const SizedBox(height: 12),
                            Text('$percentage%',
                                style: textTheme.displaySmall?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                )),
                            const SizedBox(height: 6),
                            Text(
                              'You answered $_score out of '
                              '${quiz.questions.length} correctly',
                              style: textTheme.titleMedium,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 10),
                            Text(message,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                                textAlign: TextAlign.center),
                            const SizedBox(height: 20),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              alignment: WrapAlignment.center,
                              children: [
                                FilledButton.icon(
                                  onPressed: () => _startQuiz(quiz),
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('Retake quiz'),
                                ),
                                OutlinedButton.icon(
                                  onPressed: _backToOverview,
                                  icon: const Icon(Icons.list_alt),
                                  label: const Text('All quizzes'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    const SectionHeader(
                      title: 'Answer review',
                      subtitle: 'Learn from each explanation',
                    ),
                    const SizedBox(height: 12),
                    for (var i = 0; i < _answers.length; i++) ...[
                      _buildReviewCard(context, _answers[i], i + 1),
                      const SizedBox(height: 10),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewCard(BuildContext context, _QuizAnswer answer, int number) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final question = answer.question;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  answer.isCorrect
                      ? Icons.check_circle_outline
                      : Icons.highlight_off_outlined,
                  color: answer.isCorrect
                      ? colorScheme.primary
                      : colorScheme.error,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('$number. ${question.prompt}',
                      style: textTheme.titleSmall),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Your answer: ${question.options[answer.selectedIndex]}',
              style: textTheme.bodyMedium?.copyWith(
                color: answer.isCorrect
                    ? colorScheme.primary
                    : colorScheme.error,
              ),
            ),
            if (!answer.isCorrect) ...[
              const SizedBox(height: 4),
              Text(
                'Correct answer: ${question.options[question.correctIndex]}',
                style: textTheme.bodyMedium,
              ),
            ],
            const SizedBox(height: 8),
            Text(question.explanation,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                )),
          ],
        ),
      ),
    );
  }
}
