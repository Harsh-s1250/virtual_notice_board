import 'package:flutter/material.dart';

class CreateNotice extends StatefulWidget {
  const CreateNotice({super.key});

  @override
  State<CreateNotice> createState() => _CreateNoticeState();
}

class _CreateNoticeState extends State<CreateNotice> {
  String type = "Global";
  List<String> classes = ["5A", "6A", "7B", "8C"];
  List<String> selectedClasses = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Notice")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(decoration: InputDecoration(labelText: "Title")),
            TextField(
              decoration: InputDecoration(labelText: "Description"),
              maxLines: 4,
            ),

            const SizedBox(height: 20),

            DropdownButton<String>(
              value: type,
              isExpanded: true,
              items: ["Global", "Class"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => type = v!),
            ),

            if (type == "Class")
              Expanded(
                child: ListView(
                  children: classes.map((c) {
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
                ),
              ),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Notice Created")),
                );
              },
              child: const Text("Post"),
            )
          ],
        ),
      ),
    );
  }
}