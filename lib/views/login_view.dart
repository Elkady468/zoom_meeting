import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:zoom/resoures/auth_method.dart';
import 'package:zoom/utils/function/show_snak_bar.dart';
import 'package:zoom/views/home_view.dart';
import 'package:zoom/widgets/custom_button.dart';

class LoginView extends StatelessWidget {
  LoginView({super.key});
  static const String id = "/loginId";
  final AuthMethod authMethod = AuthMethod();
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
                  Navigator.pushNamed(context, HomeView.id);
                  ShowSnakBar(context, "Sucessful");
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
