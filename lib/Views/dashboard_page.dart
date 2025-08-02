import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:round_1_project/widget_page.dart';
import 'announcements_page.dart';
import 'leaderboard_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  final String internName = "Deepanshu kumar";
  final String referralCode = "deepanshuKumar2025";
  final int totalRaised = 5000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          title: text('Dashboard', 20),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        width: 250,
        child: ListView(
          children: [
            DrawerHeader(child:
            CircleAvatar(
              child: Icon(Icons.person, color: Colors.white, size: 60,),
            ),
            ),
            ListTile(
              leading: Icon(Icons.dashboard_outlined),
              title: text('Dashboard', 15),
              onTap: () => Get.to(DashboardPage(),transition: Transition.fadeIn),
            ),
            ListTile(
              leading: Icon(Icons.list_alt_outlined),
              title: text('Leaderboard', 15),
              onTap: () => Get.to(LeaderboardPage(),transition: Transition.fadeIn),
            ),
            ListTile(
              leading: Icon(Icons.campaign_outlined),
              title: text('Announcements', 15),
              onTap: () => Get.to(AnnouncementsPage(),transition: Transition.fadeIn),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            text("Welcome, $internName", 22),
            SizedBox(height: 10),
            text("Referral Code: $referralCode"),
            SizedBox(height: 20),
            Card(
              color: Colors.teal[50],
              child: ListTile(
                leading: Icon(Icons.monetization_on, color: Colors.green),
                title: text("Total Donations Raised"),
                subtitle: text("₹$totalRaised"),
              ),
            ),
            SizedBox(height: 20),
            text("🎁 Rewards & Unlockables", 18),
            SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: [
                Chip(label: text("Bronze Badge")),
                Chip(label: text("Early Access")),
                Chip(label: text("₹1000 Milestone")),
              ],
            )
          ],
        ),
      ),
    );
  }
}

