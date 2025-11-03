import 'package:flutter/material.dart';
import 'problem_solving_screen.dart';
import 'history_screen.dart';

class ProblemListScreen extends StatelessWidget {
  final int grade;
  final String subject;

  const ProblemListScreen({
    super.key,
    required this.grade,
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    // 더미 데이터
    final problems = List.generate(
      15,
      (index) => {
        'id': index + 1,
        'title': '문제 ${index + 1}',
        'difficulty': ['쉬움', '보통', '어려움'][index % 3],
        'solved': index % 4 == 0,
        'score': index % 4 == 0 ? (80 + (index % 20)) : null,
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('고$grade - $subject'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HistoryScreen(
                    grade: grade,
                    subject: subject,
                  ),
                ),
              );
            },
            tooltip: '히스토리',
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.deepPurple.shade50, Colors.white],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '문제 목록',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  Text(
                    '풀이완료: ${problems.where((p) => p['solved'] == true).length}/${problems.length}',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.deepPurple.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: problems.length,
                itemBuilder: (context, index) {
                  final problem = problems[index];
                  return _buildProblemCard(context, problem);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProblemCard(BuildContext context, Map<String, dynamic> problem) {
    final bool isSolved = problem['solved'];
    final String difficulty = problem['difficulty'];
    final int? score = problem['score'];

    MaterialColor difficultyColor;
    switch (difficulty) {
      case '쉬움':
        difficultyColor = Colors.green;
        break;
      case '보통':
        difficultyColor = Colors.orange;
        break;
      case '어려움':
        difficultyColor = Colors.red;
        break;
      default:
        difficultyColor = Colors.grey;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProblemSolvingScreen(
                grade: grade,
                subject: subject,
                problemId: problem['id'],
                problemTitle: problem['title'],
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: isSolved ? Colors.green.shade100 : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  isSolved ? Icons.check_circle : Icons.edit_note,
                  color: isSolved ? Colors.green : Colors.grey,
                  size: 30,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      problem['title'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: difficultyColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            difficulty,
                            style: TextStyle(
                              fontSize: 12,
                              color: difficultyColor.shade900,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (isSolved && score != null) ...[
                          const SizedBox(width: 8),
                          Text(
                            '점수: $score점',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.deepPurple.shade700,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey.shade400,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
