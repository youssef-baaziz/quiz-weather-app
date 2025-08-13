import 'package:flutter/material.dart';
import 'answer.dart';
import 'question.dart';
import 'score.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  late final List<Question> _questions;
  int _qIndex = 0;
  int _score = 0;
  bool _answered = false;
  int? _selectedIndex;

  @override
  void initState() {
    super.initState();
    _questions = [
      // Math Question 1
      Question(
        text: 'What is 7 x 8?',
        options: [
          AnswerOption(label: '54', score: 0),
          AnswerOption(label: '56', score: 1),
          AnswerOption(label: '64', score: 0),
          AnswerOption(label: '58', score: 0),
        ],
        correctIndex: 1,
      ),
      // Football Question 1
      Question(
        text: 'Which country won the FIFA World Cup in 2018?',
        options: [
          AnswerOption(label: 'Brazil', score: 0),
          AnswerOption(label: 'Germany', score: 0),
          AnswerOption(label: 'France', score: 1),
          AnswerOption(label: 'Argentina', score: 0),
        ],
        correctIndex: 2,
      ),
      // Math Question 2
      Question(
        text: 'What is the value of π (pi) rounded to two decimal places?',
        options: [
          AnswerOption(label: '3.14', score: 1),
          AnswerOption(label: '2.72', score: 0),
          AnswerOption(label: '1.62', score: 0),
          AnswerOption(label: '3.41', score: 0),
        ],
        correctIndex: 0,
      ),
      // Football Question 2
      Question(
        text: 'Who is known as the "King of Football"?',
        options: [
          AnswerOption(label: 'Cristiano Ronaldo', score: 0),
          AnswerOption(label: 'Pelé', score: 1),
          AnswerOption(label: 'Lionel Messi', score: 0),
          AnswerOption(label: 'Diego Maradona', score: 0),
        ],
        correctIndex: 1,
      ),
      // Math Question 3
      Question(
        text: 'What is the square root of 81?',
        options: [
          AnswerOption(label: '7', score: 0),
          AnswerOption(label: '8', score: 0),
          AnswerOption(label: '9', score: 1),
          AnswerOption(label: '10', score: 0),
        ],
        correctIndex: 2,
      ),
      // Football Question 3
      Question(
        text: 'Which football club does Lionel Messi play for as of 2023?',
        options: [
          AnswerOption(label: 'Paris Saint-Germain', score: 0),
          AnswerOption(label: 'Inter Miami', score: 1),
          AnswerOption(label: 'Barcelona', score: 0),
          AnswerOption(label: 'Manchester City', score: 0),
        ],
        correctIndex: 1,
      ),
      // Math Question 4
      Question(
        text: 'What is 15% of 200?',
        options: [
          AnswerOption(label: '20', score: 0),
          AnswerOption(label: '25', score: 0),
          AnswerOption(label: '30', score: 1),
          AnswerOption(label: '35', score: 0),
        ],
        correctIndex: 2,
      ),
      // Football Question 4
      Question(
        text:
            'How many players are there in a football (soccer) team on the field?',
        options: [
          AnswerOption(label: '9', score: 0),
          AnswerOption(label: '10', score: 0),
          AnswerOption(label: '11', score: 1),
          AnswerOption(label: '12', score: 0),
        ],
        correctIndex: 2,
      ),
    ];
  }

  void _pick(int i) {
    if (_answered) return;
    setState(() {
      _answered = true;
      _selectedIndex = i;
      _score += _questions[_qIndex].options[i].score;
    });
  }

  void _next() {
    if (_qIndex < _questions.length - 1) {
      setState(() {
        _qIndex++;
        _answered = false;
        _selectedIndex = null;
      });
    } else {
      setState(() {
        _qIndex = _questions.length;
      });
    }
  }

  void _restart() {
    setState(() {
      _qIndex = 0;
      _score = 0;
      _answered = false;
      _selectedIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final finished = _qIndex >= _questions.length;
    if (finished) {
      return ScoreView(
        score: _score,
        total: _questions.length,
        onRestart: _restart,
      );
    }

    final q = _questions[_qIndex];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            // Top progress + header (fixed)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: LinearProgressIndicator(
                value: (_qIndex + 1) / _questions.length,
                minHeight: 7,
                borderRadius: BorderRadius.circular(8),
                backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Question ${_qIndex + 1} of ${_questions.length}',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
            const SizedBox(height: 6),

            // Scrollable content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(18.0),
                        child: Text(
                          q.text,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ...List.generate(q.options.length, (i) {
                      final isSelected = _selectedIndex == i;
                      final isCorrect = q.correctIndex == i;
                      final showState = _answered;
                      Color? btnColor;
                      if (showState) {
                        if (isCorrect) {
                          btnColor = Colors.green.shade50;
                        } else if (isSelected) {
                          btnColor = Colors.red.shade50;
                        }
                      }
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Material(
                          color:
                              btnColor ?? Theme.of(context).colorScheme.surface,
                          borderRadius: BorderRadius.circular(12),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: showState ? null : () => _pick(i),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 14.0,
                                horizontal: 12.0,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      q.options[i].label,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            color: isSelected
                                                ? Theme.of(
                                                    context,
                                                  ).colorScheme.primary
                                                : null,
                                            fontWeight: isSelected
                                                ? FontWeight.w600
                                                : null,
                                          ),
                                    ),
                                  ),
                                  if (showState)
                                    AnimatedSwitcher(
                                      duration: const Duration(
                                        milliseconds: 250,
                                      ),
                                      child: isCorrect
                                          ? Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              key: ValueKey('correct'),
                                            )
                                          : isSelected
                                          ? Icon(
                                              Icons.cancel,
                                              color: Colors.red,
                                              key: ValueKey('wrong'),
                                            )
                                          : const SizedBox.shrink(
                                              key: ValueKey('none'),
                                            ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            // Fixed bottom bar
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: Theme.of(context).colorScheme.primary,
                        size: 20,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '$_score',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 40,
                    child: FilledButton.icon(
                      icon: Icon(
                        _qIndex == _questions.length - 1
                            ? Icons.flag
                            : Icons.arrow_forward,
                      ),
                      label: Text(
                        _qIndex == _questions.length - 1 ? 'Finish' : 'Next',
                      ),
                      onPressed: _answered ? _next : null,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(90, 40),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
