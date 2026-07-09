import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DoubtSolverPage extends StatefulWidget {
  const DoubtSolverPage({super.key});

  @override
  State<DoubtSolverPage> createState() => _DoubtSolverPageState();
}

class _DoubtSolverPageState extends State<DoubtSolverPage> {
  final doubtController = TextEditingController();

  String result = "";
  bool loading = false;

  Future<void> solveDoubt() async {
    setState(() {
      loading = true;
      result = "";
    });

    try {
      final response = await http.post(
        Uri.parse(
          "https://hook.eu1.make.com/4k4tc2swwe2gvafm83oin3s7uq68dro2",
        ),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "doubt": doubtController.text,
        }),
      );

      setState(() {
        result = response.body;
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
        title: const Text("Doubt Solver"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Icon(
  Icons.psychology,
  size: 80,
  color: Colors.purple,
),

const SizedBox(height: 20),

TextField(
  controller: doubtController,
  maxLines: 5,
  decoration: InputDecoration(
    labelText: "Enter Your Doubt",
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
),

const SizedBox(height: 20),

SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton.icon(
    onPressed: solveDoubt,
    icon: const Icon(Icons.lightbulb),
    label: const Text(
      "Solve Doubt",
      style: TextStyle(fontSize: 16),
    ),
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
      ),
            ],
          ),
        ),
      ),
    );
  }
}