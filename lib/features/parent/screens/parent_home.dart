import 'package:flutter/material.dart';
import 'package:virtual_notice_board/models/notice_model.dart';
import '../widgets/notice_card.dart';

class ParentHome extends StatelessWidget {
  final List<String> parentClasses;

  ParentHome({super.key, required this.parentClasses});

  final List<Notice> allNotices = [
    Notice(
      title: "Sports Day",
      description: "Join sports event",
      type: "Global",
      targetClasses: [],
      date: "12 Feb",
    ),
    Notice(
      title: "Class Test",
      description: "Test for class 5A",
      type: "Class",
      targetClasses: ["5A"],
      date: "10 Feb",
    ),
    Notice(
      title: "Meeting",
      description: "PTM for 8C",
      type: "Class",
      targetClasses: ["8C"],
      date: "09 Feb",
    ),
  ];

  List<Notice> getFilteredNotices() {
    return allNotices.where((n) {
      if (n.type == "Global") return true;

      return n.targetClasses.any((c) => parentClasses.contains(c));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final notices = getFilteredNotices();

    return Scaffold(
      appBar: AppBar(title: const Text("Notices")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: notices.isEmpty
            ? const Center(child: Text("No Notices"))
            : ListView.builder(
                itemCount: notices.length,
                itemBuilder: (_, i) {
                  final n = notices[i];

                  return NoticeCard(
                    title: n.title,
                    desc: n.description,
                    tag: n.type,
                    date: n.date,
                  );
                },
              ),
      ),
    );
  }
}