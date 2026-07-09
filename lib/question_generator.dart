import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class QuestionGeneratorPage extends StatefulWidget {
  const QuestionGeneratorPage({super.key});

  @override
  State<QuestionGeneratorPage> createState() => _QuestionGeneratorPageState();
}

class _QuestionGeneratorPageState extends State<QuestionGeneratorPage> {
  final notesController = TextEditingController();

  String result = "";
  bool loading = false;

  Future<void> generateQuestions(String notes) async {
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
        "action": "generate_question",
        "notes": notesController.text,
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
    title: const Text("Question Generator"),
    centerTitle: true,
  ),
  body: Padding(
    padding: const EdgeInsets.all(20),
    child: SingleChildScrollView(
      child: Column(
        children: [

          const Icon(
  Icons.quiz,
  size: 80,
  color: Colors.orange,
),

const SizedBox(height: 20),

TextField(
  controller: notesController,
  maxLines: 6,
  decoration: InputDecoration(
    labelText: "Paste Notes",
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
    onPressed:(){ generateQuestions(notesController.text);},
    child: const Text("Generate Questions"),
  ),
),
const SizedBox(height: 20),

loading
    ? const CircularProgressIndicator()
    : Card(
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Text(result),
        ),
      ),        ]
      ),
    ),
  ),
);
  }
}
