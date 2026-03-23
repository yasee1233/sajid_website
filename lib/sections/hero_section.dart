import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onQuotePressed;

  const HeroSection({super.key, required this.onQuotePressed});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 800;

    return Container(
      width: double.infinity,
      color: Colors.black,
      child: Stack(
        children: [
          // Background pattern or subtle image
          Positioned.fill(
            child: Opacity(
              opacity: 0.3,
              child: Image.asset(
                'assets/images/hero_bg.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
            child: Flex(
              direction: isMobile ? Axis.vertical : Axis.horizontal,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Left Side: Text Content
                if (isMobile)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: _buildHeroTextContent(isMobile, onQuotePressed),
                  )
                else
                  Expanded(
                    flex: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: _buildHeroTextContent(isMobile, onQuotePressed),
                    ),
                  ),
                if (!isMobile) const SizedBox(width: 50),
                if (isMobile) const SizedBox(height: 50),
                // Right Side: Sajid's Image
                if (isMobile)
                  _buildHeroImage(isMobile)
                else
                  Expanded(
                    flex: 1,
                    child: _buildHeroImage(isMobile),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildHeroTextContent(bool isMobile, VoidCallback onQuotePressed) {
    return [
      Text(
        'EXPERT CONSTRUCTION & SHUTTERING',
        style: GoogleFonts.oswald(
          color: Colors.orange,
          fontSize: isMobile ? 18 : 24,
          letterSpacing: 4,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 20),
      Text(
        'SAJID\nHUSSAIN',
        textAlign: isMobile ? TextAlign.center : TextAlign.start,
        style: GoogleFonts.oswald(
          color: Colors.white,
          fontSize: isMobile ? 50 : 100,
          fontWeight: FontWeight.w900,
          height: 1.0,
        ),
      ),
      const SizedBox(height: 10),
      Text(
        'SHUTTERING CONTRACTOR',
        textAlign: isMobile ? TextAlign.center : TextAlign.start,
        style: GoogleFonts.oswald(
          color: Colors.white70,
          fontSize: isMobile ? 24 : 42,
          fontWeight: FontWeight.normal,
          letterSpacing: 2,
        ),
      ),
      const SizedBox(height: 40),
      Container(
        width: 80,
        height: 4,
        color: Colors.orange,
      ),
      const SizedBox(height: 40),
      SizedBox(
        width: isMobile ? 220 : 280,
        height: 65,
        child: ElevatedButton(
          onPressed: onQuotePressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.black,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
            elevation: 10,
          ),
          child: Text(
            'GET A FREE QUOTE',
            style: GoogleFonts.oswald(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ];
  }

  Widget _buildHeroImage(bool isMobile) {
    return Center(
      child: Container(
        constraints: BoxConstraints(
          maxWidth: isMobile ? 350 : 500,
          maxHeight: isMobile ? 450 : 650,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.orange, width: 8),
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withValues(alpha: 0.3),
              blurRadius: 30,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Image.asset(
          'assets/images/sajid.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
