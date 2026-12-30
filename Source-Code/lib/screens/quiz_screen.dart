import 'package:flutter/material.dart';
import '../data/quiz_data.dart';
import '../services/learning_stats_manager.dart';
import '../theme/etiqora_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _showResults = false;
  final Map<int, int> _answers = {};

  QuizQuestion get _currentQuestion => culturalQuizQuestions[_currentIndex];
  bool get _hasAnswered => _selectedOption != null;
  bool get _isLastQuestion => _currentIndex == culturalQuizQuestions.length - 1;

  void _selectOption(int optionIndex) {
    if (_hasAnswered) return;
    setState(() {
      _selectedOption = optionIndex;
      _answers[_currentIndex] = optionIndex;
      if (optionIndex == _currentQuestion.correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (!_hasAnswered) return;
    if (_isLastQuestion) {
      LearningStatsManager.instance.recordQuizResult(
        score: _score,
        total: culturalQuizQuestions.length,
      );
      setState(() => _showResults = true);
      return;
    }
    setState(() {
      _currentIndex++;
      _selectedOption = null;
    });
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _showResults = false;
      _answers.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      appBar: AppBar(
        title: const Text('Cultural Etiquette Quiz'),
      ),
      body: SafeArea(
        child: _showResults ? _buildResults(context) : _buildQuestion(context),
      ),
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final question = _currentQuestion;
    final total = culturalQuizQuestions.length;
    final progress = (_currentIndex + 1) / total;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        // Progress and live score bar
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Question ${_currentIndex + 1} of $total',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: EtiqoraColors.midnightInk,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'Score: $_score',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFF3C892),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor: EtiqoraColors.hairline,
            valueColor: const AlwaysStoppedAnimation<Color>(
              EtiqoraColors.heritageGold,
            ),
          ),
        ),
        const SizedBox(height: 22),

        // Question card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: EtiqoraColors.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: EtiqoraColors.hairline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(question.flag, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: EtiqoraColors.warmSand,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${question.country} · ${question.category}'.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.9,
                        color: EtiqoraColors.midnightInk,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                question.question,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 20,
                      height: 1.35,
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Answer options
        ...List.generate(question.options.length, (index) {
          final isSelected = _selectedOption == index;
          final isCorrect = index == question.correctIndex;

          Color bgColor = EtiqoraColors.surface;
          Color borderColor = EtiqoraColors.hairline;
          Color textColor = EtiqoraColors.midnightInk;
          IconData? trailingIcon;

          if (_hasAnswered) {
            if (isCorrect) {
              bgColor = EtiqoraColors.deepSage.withValues(alpha: 0.12);
              borderColor = EtiqoraColors.deepSage;
              textColor = EtiqoraColors.deepSage;
              trailingIcon = Icons.check_circle_rounded;
            } else if (isSelected) {
              bgColor = EtiqoraColors.terracotta.withValues(alpha: 0.12);
              borderColor = EtiqoraColors.terracotta;
              textColor = EtiqoraColors.terracotta;
              trailingIcon = Icons.cancel_rounded;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: _hasAnswered ? null : () => _selectOption(index),
              borderRadius: BorderRadius.circular(16),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: borderColor, width: 1.4),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: borderColor.withValues(
                          alpha: _hasAnswered && (isCorrect || isSelected)
                              ? 0.18
                              : 0.35,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        String.fromCharCode(65 + index),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: _hasAnswered && (isCorrect || isSelected)
                              ? textColor
                              : EtiqoraColors.midnightInk,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        question.options[index],
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                    ),
                    if (trailingIcon != null)
                      Icon(trailingIcon, color: textColor, size: 22),
                  ],
                ),
              ),
            ),
          );
        }),

        // Explanation banner after answering
        if (_hasAnswered) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: EtiqoraColors.warmSand,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  _selectedOption == question.correctIndex
                      ? Icons.auto_awesome_rounded
                      : Icons.lightbulb_outline_rounded,
                  color: EtiqoraColors.heritageGold,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _selectedOption == question.correctIndex
                            ? 'Correct!'
                            : 'Correct answer: ${question.options[question.correctIndex]}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: EtiqoraColors.midnightInk,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        question.explanation,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 52,
            child: FilledButton(
              onPressed: _nextQuestion,
              style: FilledButton.styleFrom(
                backgroundColor: EtiqoraColors.midnightInk,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: Text(_isLastQuestion ? 'View Results' : 'Next Question'),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResults(BuildContext context) {
    final total = culturalQuizQuestions.length;
    final percent = ((_score / total) * 100).round();
    final title = percent >= 80
        ? 'Cultural Ambassador!'
        : percent >= 50
            ? 'Thoughtful Explorer'
            : 'Great Beginning';

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                EtiqoraColors.midnightInk,
                Color(0xFF2D3E52),
              ],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.emoji_events_outlined,
                size: 46,
                color: Color(0xFFF3C892),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'You scored $_score out of $total ($percent%)',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 46,
                child: FilledButton.icon(
                  onPressed: _restartQuiz,
                  style: FilledButton.styleFrom(
                    backgroundColor: EtiqoraColors.heritageGold,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                  icon: const Icon(Icons.replay_rounded, size: 18),
                  label: const Text('Retake Quiz'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Answer Review',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        ...List.generate(total, (index) {
          final question = culturalQuizQuestions[index];
          final picked = _answers[index];
          final isCorrect = picked == question.correctIndex;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isCorrect
                              ? Icons.check_circle_rounded
                              : Icons.cancel_rounded,
                          color: isCorrect
                              ? EtiqoraColors.deepSage
                              : EtiqoraColors.terracotta,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${question.flag} ${question.country} · Q${index + 1}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: EtiqoraColors.mutedSlate,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      question.question,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Correct answer: ${question.options[question.correctIndex]}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: EtiqoraColors.deepSage,
                      ),
                    ),
                    if (!isCorrect && picked != null)
                      Text(
                        'Your answer: ${question.options[picked]}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: EtiqoraColors.terracotta,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
