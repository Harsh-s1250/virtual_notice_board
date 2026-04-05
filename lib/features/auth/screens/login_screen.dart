import 'package:flutter/material.dart';
import 'package:virtual_notice_board/features/parent/screens/parent_home.dart';
import 'package:virtual_notice_board/features/teacher/screens/teacher_home.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String role = "Parent";

  List<String> classes = ["5A", "6A", "7B", "8C"];
  List<String> selectedClasses = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 60),
            const Text("Login", style: TextStyle(fontSize: 26)),

            TextField(decoration: InputDecoration(labelText: "Email")),
            TextField(decoration: InputDecoration(labelText: "Password")),

            const SizedBox(height: 20),

            /// Role Selection
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: const Text("Parent"),
                  selected: role == "Parent",
                  onSelected: (_) => setState(() => role = "Parent"),
                ),
                const SizedBox(width: 10),
                ChoiceChip(
                  label: const Text("Teacher"),
                  selected: role == "Teacher",
                  onSelected: (_) => setState(() => role = "Teacher"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Parent Class Selection
            if (role == "Parent")
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Select Child Classes"),
                  ...classes.map((c) {
                    return CheckboxListTile(
                      title: Text(c),
                      value: selectedClasses.contains(c),
                      onChanged: (val) {
                        setState(() {
                          val!
                              ? selectedClasses.add(c)
                              : selectedClasses.remove(c);
                        });
                      },
                    );
                  }).toList(),
                ],
              ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                if (role == "Parent") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ParentHome(
                        parentClasses: selectedClasses,
                      ),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TeacherHome()),
                  );
                }
              },
              child: const Text("Login"),
            )
          ],
        ),
      ),
    );
  }
}