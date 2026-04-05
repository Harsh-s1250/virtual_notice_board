import 'package:flutter/material.dart';
import 'create_notice.dart';

class TeacherHome extends StatelessWidget {
  const TeacherHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Teacher Dashboard")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateNotice()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: const Center(child: Text("Your Notices Here")),
    );
  }
}