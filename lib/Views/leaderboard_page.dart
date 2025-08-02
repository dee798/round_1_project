import 'package:flutter/material.dart';
import 'package:round_1_project/widget_page.dart';

class LeaderboardPage extends StatelessWidget {
  LeaderboardPage({super.key});

  final List<Map<String, dynamic>> leaderboard = [
    {"name": "Armuja Sharma", "donation": 5000},
    {"name": "Neha Singh", "donation": 4500},
    {"name": "Ravi Kumar", "donation": 4000},
    {"name": "Anjali Mehta", "donation": 3500},
    {"name": "Rohit Verma", "donation": 3000},
    {"name": "Neha Singh", "donation": 4500},
    {"name": "Ravi Kumar", "donation": 4000},
    {"name": "Anjali Mehta", "donation": 3500},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
          title: text('Leaderboard', 20),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: leaderboard.length,
        itemBuilder: (context, index) {
          final item = leaderboard[index];
          return ListTile(
            leading: CircleAvatar(
                backgroundColor: Color(0xFF325AFB),
                radius: 15,
                child: text("${index + 1}", 13, Colors.white)),
            title: text(item['name'], 14),
            trailing: text("₹${item['donation']}", 14),
          );
        },
      ),
    );
  }
}
