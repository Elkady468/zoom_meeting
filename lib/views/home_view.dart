import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:zoom/resoures/auth_method.dart';
import 'package:zoom/widgets/custom_button.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key, required this.authMethod});
  static const String id = "/homeId";
  final AuthMethod authMethod;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 2),
            Text(
              "Start or Join a Meeting",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            Image.asset("assets/images/onboarding.jpg"),
            Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: CustomButton(
                text: "Google Sign In",
                onTap: () async {
                  await authMethod.signInWithGoogle();
                  log("success");
                },
              ),
            ),
            Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
