import 'package:flutter/material.dart';
import 'problem_list_screen.dart';

class SubjectSelectionScreen extends StatelessWidget {
  final int grade;

  const SubjectSelectionScreen({super.key, required this.grade});

  @override
  Widget build(BuildContext context) {
    final subjects = _getSubjectsByGrade();

    return Scaffold(
      appBar: AppBar(
        title: Text('고$grade - 과목 선택'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.deepPurple.shade50, Colors.white],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  '과목을 선택해주세요',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: subjects.length,
                  itemBuilder: (context, index) {
                    return _buildSubjectCard(
                      context,
                      subjects[index]['name']!,
                      subjects[index]['icon']!,
                      subjects[index]['color']!,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getSubjectsByGrade() {
    return [
      {
        'name': '수학 I',
        'icon': Icons.functions,
        'color': Colors.blue,
      },
      {
        'name': '수학 II',
        'icon': Icons.calculate,
        'color': Colors.green,
      },
      {
        'name': '미적분',
        'icon': Icons.show_chart,
        'color': Colors.orange,
      },
      {
        'name': '기하',
        'icon': Icons.change_history,
        'color': Colors.purple,
      },
      {
        'name': '확률과 통계',
        'icon': Icons.pie_chart,
        'color': Colors.red,
      },
      {
        'name': '수학(상)',
        'icon': Icons.auto_graph,
        'color': Colors.teal,
      },
    ];
  }

  Widget _buildSubjectCard(
    BuildContext context,
    String subject,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProblemListScreen(
                grade: grade,
                subject: subject,
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(15),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Colors.blue.shade300, Colors.blue.shade600],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 50,
                color: Colors.white,
              ),
              const SizedBox(height: 10),
              Text(
                subject,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
