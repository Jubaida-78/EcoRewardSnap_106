import 'package:app/pages/frontpage.dart';
import 'package:flutter/material.dart';
//import 'pages/frontpage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: "https://couwqkfuujlvjvewfixd.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNvdXdxa2Z1dWpsdmp2ZXdmaXhkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTcyNDMzNDcsImV4cCI6MjA3MjgxOTM0N30.htotByHSlGQaF6um1gZp6X99P4W6u-RkCYI-DBtnzlA",
  );

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoRewardSnap',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      home:FrontPage(),
    );
  }
}

