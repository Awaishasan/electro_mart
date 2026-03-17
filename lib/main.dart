import 'package:electro_mark/core/utils/app_theme.dart';
import 'package:electro_mark/view/screens/dashboard_screen.dart';
import 'package:electro_mark/view/widgets/dashbaord_screen_widegts/app_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main()  async{
  await dotenv.load(fileName: ".env");
   await Supabase.initialize(url: dotenv.env['PROJECT_URL']!, anonKey:dotenv.env['PUBLIC_KEY']! );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const AppBottomNavBar(),
    );
  }
}



