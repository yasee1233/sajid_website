import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Navbar extends StatelessWidget {
  final Function(int) onNavTap;

  const Navbar({super.key, required this.onNavTap});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                color: Colors.orange,
                child: const Center(
                  child: Icon(Icons.construction, color: Colors.black, size: 28),
                ),
              ),
              const SizedBox(width: 15),
              Text(
                'SAJID SHUTTERING',
                style: GoogleFonts.oswald(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
          // Nav Items
          if (!isMobile)
            Row(
              children: [
                _buildNavItem('HOME', 0),
                _buildNavItem('SERVICES', 1),
                _buildNavItem('GALLERY', 2),
                _buildNavItem('CONTACT', 3),
              ],
            ),
          if (isMobile)
            IconButton(
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
              icon: const Icon(Icons.menu, color: Colors.orange),
            ),
        ],
      ),
    );
  }

  Widget _buildNavItem(String label, int index) {
    return InkWell(
      onTap: () => onNavTap(index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(
          label,
          style: GoogleFonts.oswald(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}
