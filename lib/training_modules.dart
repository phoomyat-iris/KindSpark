import 'package:flutter/material.dart';
import 'package:flutter_application_1/app_theme.dart';
import 'package:flutter_application_1/app_background.dart';
import 'package:flutter_application_1/home_nav_button.dart';
import 'package:flutter_application_1/kindspark_logo.dart';

class Screen5 extends StatelessWidget {
  const Screen5({super.key});

  @override
  Widget build(BuildContext context) {
    return const ModuleListScreen();
  }
}

class ModuleListScreen extends StatelessWidget {
  const ModuleListScreen({super.key});

  final List<String> modules = const ["Compliance Briefing", "Safety Quiz"];

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            const KindSparkLogo(),
            const SizedBox(height: 12),
            Text(
              'E-Learning Modules',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.deepPink,
                    fontSize: 22,
                  ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: modules.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      if (index == 0) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const BriefingScreen()),
                        );
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => QuizScreen()),
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.primaryPink),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              modules[index],
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                          const Icon(Icons.chevron_right,
                              color: AppColors.deepPink),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            HomeNavButton(
              onTap: () =>
                  Navigator.of(context).popUntil((route) => route.isFirst),
            ),
          ],
        ),
      ),
    );
  }
}

// Compliance Briefing Module
class BriefingScreen extends StatelessWidget {
  const BriefingScreen({super.key});

  final String briefingText = """
Welcome to the compliance briefing.
- Always wear safety gear.
- Follow emergency procedures.
- Report unsafe conditions immediately.
""";

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            const KindSparkLogo(),
            const SizedBox(height: 12),
            Text(
              'Compliance Briefing',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.deepPink,
                    fontSize: 22,
                  ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.primaryPink),
              ),
              child: Text(
                briefingText,
                style: const TextStyle(fontSize: 16, color: AppColors.textDark),
              ),
            ),
            const Spacer(),
            HomeNavButton(
              onTap: () =>
                  Navigator.of(context).popUntil((route) => route.isFirst),
            ),
          ],
        ),
      ),
    );
  }
}

// Quiz Module
class QuizScreen extends StatefulWidget {
  QuizScreen({super.key});

  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _score = 0;
  int _currentQuestion = 0;

  final List<Map<String, Object>> _questions = [
    {
      "question": "What should you wear on site?",
      "answers": ["Casual clothes", "Safety gear", "Sandals"],
      "correct": 1,
    },
    {
      "question": "Who do you report unsafe conditions to?",
      "answers": ["Supervisor", "Friend", "Ignore it"],
      "correct": 0,
    },
  ];

  void _answerQuestion(int selected) {
    if (selected == _questions[_currentQuestion]["correct"]) {
      _score++;
    }
    setState(() {
      _currentQuestion++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final goHome =
        () => Navigator.of(context).popUntil((route) => route.isFirst);

    if (_currentQuestion < _questions.length) {
      var q = _questions[_currentQuestion];
      return AppBackground(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              const KindSparkLogo(),
              const SizedBox(height: 12),
              Text(
                'Safety Quiz',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.deepPink,
                      fontSize: 22,
                    ),
              ),
              const SizedBox(height: 20),
              Text(
                q["question"] as String,
                style: const TextStyle(
                    fontSize: 18, color: AppColors.textDark),
              ),
              const SizedBox(height: 16),
              ...(q["answers"] as List<String>).asMap().entries.map((entry) {
                int idx = entry.key;
                String ans = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _answerQuestion(idx),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryPink,
                      ),
                      child: Text(ans),
                    ),
                  ),
                );
              }).toList(),
              const Spacer(),
              HomeNavButton(onTap: goHome),
            ],
          ),
        ),
      );
    } else {
      return AppBackground(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              const KindSparkLogo(),
              const SizedBox(height: 12),
              Text(
                'Quiz Complete',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.deepPink,
                      fontSize: 22,
                    ),
              ),
              const Spacer(),
              Icon(Icons.workspace_premium_rounded,
                  size: 64, color: AppColors.deepPink),
              const SizedBox(height: 16),
              Text(
                "Your score: $_score/${_questions.length}",
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark),
              ),
              const Spacer(),
              HomeNavButton(onTap: goHome),
            ],
          ),
        ),
      );
    }
  }
}