import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; 
import 'firebase_options.dart';
import 'package:nexus/about.dart';
import 'package:nexus/connect.dart';
import 'package:nexus/intro.dart';
import 'package:nexus/mission.dart';
import 'package:nexus/on.dart';
import 'package:nexus/prev.dart';
import 'package:nexus/upcoming.dart';
import 'package:nexus/vision.dart';

void main() async{
    WidgetsFlutterBinding.ensureInitialized(); // NEW: ensures Firebase initializes correctly
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // NEW
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        'up': (context) => const upcomingevents(), // Route for Upcoming Events
        'on': (context) => const ongoing(),  // Route for Ongoing Events
        'previous': (context) => const Previous(),
        'about': (context)=> const About(),
        'mission': (context)=> const Mission(),
        'vision': (context)=> const Vision(),
        'connect': (context)=> const Connect(), // Route for Previous Events
      },
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromRGBO(64, 147, 206, 100),
      ),
      home: const NEXus(),
    );
  
  }
}