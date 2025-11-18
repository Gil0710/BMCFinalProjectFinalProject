import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

// --- NEW COLOR PALETTE ---

// Dark charcoal gray (text, outlines, icons)
const Color kCharcoal = Color(0xFF3D4347);

// Teal blue (tools, accent shapes)
const Color kTealAccent = Color(0xFF4FA3A5);

// Mustard gold (hammer handle, gear)
const Color kMustard = Color(0xFFE3A547);

// Soft leaf green (sprout)
const Color kLeafGreen = Color(0xFF70A94F);

// Light warm off-white (app background)
const Color kSoftCream = Color(0xFFF5F5ED);

// ----------------------------------------------

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );

  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Build & Bloom',

      theme: ThemeData(
        // --- COLOR SCHEME USING NEW PALETTE ---
        colorScheme: ColorScheme.fromSeed(
          seedColor: kTealAccent,
          brightness: Brightness.light,
          primary: kTealAccent,
          onPrimary: Colors.white,
          secondary: kMustard,
          background: kSoftCream,
        ),

        useMaterial3: true,

        // Background for all screens
        scaffoldBackgroundColor: kSoftCream,

        // Global text font
        textTheme: GoogleFonts.latoTextTheme(
          Theme.of(context).textTheme,
        ).apply(
          bodyColor: kCharcoal,
          displayColor: kCharcoal,
        ),

        // Global Button Style
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kTealAccent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        // Global TextField Style
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kCharcoal),
          ),
          labelStyle: TextStyle(color: kCharcoal.withOpacity(0.7)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: kTealAccent,
              width: 2.0,
            ),
          ),
        ),

        // Card Style
        cardTheme: CardThemeData(
          elevation: 1,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
        ),

        // AppBar Style
        appBarTheme: const AppBarTheme(
          backgroundColor: kTealAccent,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
      ),

      home: const AuthWrapper(),
    );
  }
}
