import 'package:flutter/material.dart';
// import 'package:flutter_application_1/instruments.dart';
import 'package:flutter_application_1/login.dart';
// import 'package:flutter_application_1/page.dart';
// import 'package:flutter_application_1/page_buah.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://bhrroinlawcrdpclxyml.supabase.co', // URL project Supabase
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJocnJvaW5sYXdjcmRwY2x4eW1sIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDU0NTIwMDMsImV4cCI6MjA2MTAyODAwM30.8E_QtcGeoJrH_Pnq7edrnch-9KK4Vgf_-Z0fqmGRe6M', // ANON KEY
  );
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignInPage(),
    );
  }
}