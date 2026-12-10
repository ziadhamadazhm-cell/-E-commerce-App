import 'package:e_commerce_app/utilitles/router.dart';
import 'package:e_commerce_app/utilitles/routs.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        scaffoldBackgroundColor: Color(0xFFF9F9F9),
            primaryColor: Colors.red,
          textSelectionTheme: const TextSelectionThemeData(
          cursorColor: Colors.black, // لون خط المؤشر العمودي
      selectionHandleColor: Color(0xFFDB3022), // لون القطرة (المقبض)
      selectionColor: Color(0x33DB3022), // لون تظليل النص عند التحديد (شفاف قليلاً)
    ),
      ),
      debugShowCheckedModeBanner: false,

      onGenerateRoute:onGenrated ,
      initialRoute: AppRouts.AuthPageRoute
      ,
    );
  }
}
