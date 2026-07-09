import 'package:flutter/material.dart';
import 'study_planner.dart';
import 'question_generator.dart';
import 'doubt_solver.dart';

void main() {
  runApp(const EduAssistAI());
}

class EduAssistAI extends StatelessWidget {
  const EduAssistAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EduAssist AI',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text("EduAssist AI"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
const Icon(
  Icons.school,
  size: 80,
  color: Colors.blue,
),

            const SizedBox(height: 10),

            const Text(
              "Your AI Learning Companion",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 40),

            _featureButton(
              context,
              "Study Planner",
              Icons.calendar_month,
              Colors.green,
              const StudyPlannerPage(),
            ),

            const SizedBox(height: 20),

            _featureButton(
              context,
              "Question Generator",
              Icons.quiz,
              Colors.orange,
              const QuestionGeneratorPage(),
            ),

            const SizedBox(height: 20),

            _featureButton(
              context,
              "Doubt Solver",
              Icons.psychology,
              Colors.purple,
              const DoubtSolverPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _featureButton(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 70,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
        ),
        icon: Icon(icon),
        label: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => page,
            ),
          );
        },
      ),
    );
  }
}