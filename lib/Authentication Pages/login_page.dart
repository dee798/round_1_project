import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:round_1_project/Views/dashboard_page.dart';
import 'package:round_1_project/widget_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            textFormField('Enter your email'),
            SizedBox(height: 10),
            textFormField('Enter your password'),
            SizedBox(height: 20),
            Row(
              children: [
                button((){
                  Get.to(
                   DashboardPage(),
                    transition: Transition.fade,
                  );

                }, text('Login', 14, Colors.white)),
              ],
            ),
            SizedBox(height: 20),
            text('Forgot Password ?')
          ],
        ),
      ),
    );
  }
}
