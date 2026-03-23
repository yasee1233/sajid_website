import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'sections/hero_section.dart';
import 'sections/services_section.dart';
import 'sections/gallery_section.dart';
import 'sections/contact_section.dart';
import 'widgets/navbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sajid Shuttering - Construction Contractor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.black,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
          brightness: Brightness.dark,
        ),
      ),
      home: const MainWebsite(),
    );
  }
}

class MainWebsite extends StatefulWidget {
  const MainWebsite({super.key});

  @override
  State<MainWebsite> createState() => _MainWebsiteState();
}

class _MainWebsiteState extends State<MainWebsite> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _sectionKeys = List.generate(4, (index) => GlobalKey());

  void _scrollToSection(int index) {
    final context = _sectionKeys[index].currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutExpo,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: Drawer(
        backgroundColor: Colors.black,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.orange),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.construction, size: 50, color: Colors.black),
                  const SizedBox(height: 10),
                  Text(
                    'SAJID SHUTTERING',
                    style: GoogleFonts.oswald(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            _buildDrawerItem('HOME', 0),
            _buildDrawerItem('SERVICES', 1),
            _buildDrawerItem('GALLERY', 2),
            _buildDrawerItem('CONTACT', 3),
          ],
        ),
      ),
      body: Stack(
        children: [
          ListView(
            controller: _scrollController,
            children: [
              HeroSection(
                key: _sectionKeys[0],
                onQuotePressed: () => _scrollToSection(3),
              ),
              ServicesSection(key: _sectionKeys[1]),
              GallerySection(key: _sectionKeys[2]),
              ContactSection(key: _sectionKeys[3]),
              _buildFooter(),
            ],
          ),
          // Sticky Navbar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Navbar(onNavTap: _scrollToSection),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(String title, int index) {
    return ListTile(
      title: Text(
        title,
        style: GoogleFonts.oswald(color: Colors.white, fontSize: 18),
      ),
      onTap: () {
        Navigator.pop(context);
        _scrollToSection(index);
      },
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      color: Colors.black,
      child: Column(
        children: [
          const Divider(color: Colors.white24),
          const SizedBox(height: 20),
          Text(
            '© 2026 SAJID SHUTTERING & CONSTRUCTION. ALL RIGHTS RESERVED.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: Colors.white38,
              fontSize: 12,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'DESIGNED BY ANTIGRAVITY',
            style: GoogleFonts.inter(
              color: Colors.orange.withValues(alpha: 0.5),
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
