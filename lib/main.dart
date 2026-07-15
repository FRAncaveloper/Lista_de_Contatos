import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'ui/home_page.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Contatos 8-Bit',
    theme: ThemeData(
      // Configuração de fonte Pixel Art usando Google Fonts (VT323 é bem legível e tem aspecto retro)
      textTheme: GoogleFonts.vt323TextTheme(),
      primarySwatch: Colors.green,
      scaffoldBackgroundColor: const Color(0xFFF0F0F0), // Fundo levemente cinza
    ),
    home: const HomePage(),
  ));
}
