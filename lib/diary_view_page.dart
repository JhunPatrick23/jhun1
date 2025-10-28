import 'package:flutter/material.dart';

class DiaryViewPage extends StatelessWidget {
  final String diaryEntry;

  const DiaryViewPage({super.key, required this.diaryEntry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD3E7DF),
      appBar: AppBar(
        title: const Text("My Diary Entry"),
        backgroundColor: Color(0xFF3B6B4B),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade300,
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Text(
            diaryEntry,
            style: const TextStyle(
              fontSize: 16,
              height: 1.5,
              fontFamily: 'Poppins',
            ),
          ),
        ),
      ),
    );
  }
}
