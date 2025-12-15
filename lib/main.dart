import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/makeup_viewmodel.dart';
import 'views/dashboard_view.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const GlowUpApp());
}

class GlowUpApp extends StatelessWidget {
  const GlowUpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MakeupViewModel()..loadProducts(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'GlowUp Manager',
        theme: ThemeData(
          textTheme: GoogleFonts.poppinsTextTheme(),
          colorSchemeSeed: Colors.pinkAccent,
          useMaterial3: true,
        ),
        home: const DashboardView(),
      ),
    );
  }
}