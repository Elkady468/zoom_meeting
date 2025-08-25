import 'package:flutter/material.dart';
import 'package:zoom/resoures/auth_method.dart';
import 'package:zoom/utils/colors.dart';
import 'package:zoom/views/home_view.dart';
import 'package:zoom/views/login_view.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ZoomMeeting());
}

class ZoomMeeting extends StatelessWidget {
  const ZoomMeeting({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Zoom Meeting",
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: backgroundColor,
      ),
      routes: {
        LoginView.id: (context) => LoginView(),
        HomeView.id: (context) => HomeView(),
      },
      home: StreamBuilder(
        stream: AuthMethod().getAuthChange,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return CircularProgressIndicator();
          }
          if (snapshot.hasData) {
            return HomeView();
          }
          return LoginView();
        },
      ),
    );
  }
}
