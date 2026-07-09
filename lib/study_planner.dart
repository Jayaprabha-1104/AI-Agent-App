import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class StudyPlannerPage extends StatefulWidget {
  const StudyPlannerPage({super.key});

  @override
  State<StudyPlannerPage> createState() => _StudyPlannerPageState();
}

class _StudyPlannerPageState extends State<StudyPlannerPage> {
  final subjectController = TextEditingController();
  final daysController = TextEditingController();

  String result = "";
  bool loading = false;

  Future<void> generatePlan(
    String topic,
    String totalDays,
) async {
  setState(() {
    loading = true;
    result = "";
  });

  const String sharedWebhookUrl =
      'https://hook.eu1.make.com/rigynhfh23vio03w45gu8ra627ak5jj9';

  try {
    final response = await http.post(
      Uri.parse(sharedWebhookUrl),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "action": "create_planner",
        "topic": subjectController.text,
        "days": daysController.text,
      }),
    );

    setState(() {
      result =
          "Status: ${response.statusCode}\n\n${response.body}";
    });
  } catch (e) {
    setState(() {
      result = "Error: $e";
    });
  }

  setState(() {
    loading = false;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  appBar: AppBar(
    title: const Text("Study Planner"),
    centerTitle: true,
  ),
  body: Padding(
    padding: const EdgeInsets.all(20),
    child: SingleChildScrollView(
      child: Column(
        children: [

          const Icon(
            Icons.calendar_month,
            size: 80,
            color: Colors.green,
          ),

          const SizedBox(height: 20),

          TextField(
            controller: subjectController,
            decoration: InputDecoration(
              labelText: "Subject",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 15),

          TextField(
            controller: daysController,
            decoration: InputDecoration(
              labelText: "Days Left",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed:(){ generatePlan(subjectController.text,daysController.text);},
              child: const Text(
                "Generate Study Plan",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),

          const SizedBox(height: 20),

          Card(
            elevation: 5,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Text(result),
            ),
          ),
        ],
      ),
    ),
  ),
);
  }
}