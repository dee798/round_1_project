import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:round_1_project/Authentication%20Pages/create_page.dart';
import 'package:round_1_project/Authentication%20Pages/login_page.dart';
import 'package:round_1_project/widget_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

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
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            text('Welcome', 23),
            Image.asset('assets/images/home.png'),
            Row(
              children: [
                button((){
                  Get.to(
                      LoginPage(),
                      transition: Transition.leftToRight,
                  );

                }, text('Login', 14, Colors.white)),
                Spacer(),
                button((){
                  Get.to(
                      CreatePage(),
                    transition: Transition.rightToLeft,
                  );
                }, text('Register', 14, Colors.white)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
