import 'package:flutter/material.dart';
import 'package:zoom/utils/colors.dart';
import 'package:zoom/views/home_view.dart';

void main() {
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
      routes: {HomeView.id: (context) => HomeView()},
      initialRoute: HomeView.id,
    );
  }
}
