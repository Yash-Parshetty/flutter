import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class InputWithButton extends StatefulWidget {
  const InputWithButton({super.key});

  @override
  State<InputWithButton> createState() => _InputWithButtonState();
}

class _InputWithButtonState extends State<InputWithButton> {
  final TextEditingController _controller = TextEditingController();

  String result = ""; // ✅ state variable

  Future<void> jokes() async {
    try {
      final url = Uri.parse(
          'https://v2.jokeapi.dev/joke/Programming?blacklistFlags=nsfw,religious,political,racist,sexist,explicit'
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          if (data['type'] == 'twopart') {
            result = "${data['setup']} \n${data['delivery']}";
          } else {
            result = data['joke'];
          }
        });

      } else {
        print("Server error: ${response.statusCode}");
      }

    } catch (e) {
      print("Exception occurred: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: "Enter text",
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: jokes,
                child: const Text("Submit"),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            result,
            style: const TextStyle(fontSize: 16, backgroundColor: Colors.red),
          ),
        ],
      ),
    );
  }
}