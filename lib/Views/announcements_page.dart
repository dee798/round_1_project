import 'package:flutter/material.dart';
import 'package:round_1_project/widget_page.dart';

class AnnouncementsPage extends StatelessWidget {
  AnnouncementsPage({super.key});

  final List<String> announcements = [
    "🎉 New badge unlocked for ₹5000+ donors!",
    "📣 Intern meet-up this Sunday at 4PM",
    "💡 Tip: Use your referral code in WhatsApp groups",
    "🎉 New badge unlocked for ₹3000+ donors!",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: text('Announcements', 20),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView.builder(
          itemCount: announcements.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Chip(
                padding: EdgeInsets.zero,
                backgroundColor: Colors.grey.shade100,
                label: ListTile(
                leading: Icon(Icons.campaign),
                title: text(announcements[index], 14),
              ),),
            );
          },
        ),
      ),
    );
  }
}
