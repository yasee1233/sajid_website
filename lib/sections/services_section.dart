import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      color: const Color(0xFF121212),
      child: Column(
        children: [
          Text(
            'OUR SERVICES',
            style: GoogleFonts.oswald(
              color: Colors.orange,
              fontSize: 24,
              letterSpacing: 4,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'WHAT WE DO BEST',
            style: GoogleFonts.oswald(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 50),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: isMobile ? 1 : 2,
            childAspectRatio: isMobile ? 1.5 : 2.5,
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            children: const [
              ServiceCard(
                title: 'IRON SHUTTERING',
                description: 'Strong and durable iron shuttering for high-rise buildings and complex structures. Precision-engineered for safety.',
                icon: Icons.architecture,
              ),
              ServiceCard(
                title: 'WOOD SHUTTERING',
                description: 'Traditional wood shuttering services for residential and commercial projects. Flexible and cost-effective solutions.',
                icon: Icons.construction,
              ),
              ServiceCard(
                title: 'MACHINE SHUTTERING',
                description: 'Modern machine-based shuttering for faster construction cycles. Advanced technology for superior results.',
                icon: Icons.precision_manufacturing,
              ),
              ServiceCard(
                title: 'HALL CONSTRUCTION',
                description: 'Specialized in large-scale hall construction with wide spans and robust structural integrity.',
                icon: Icons.domain,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const ServiceCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        border: Border(
          left: BorderSide(color: Colors.orange, width: 5),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.orange, size: 50),
          const SizedBox(width: 30),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: GoogleFonts.oswald(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  description,
                  style: GoogleFonts.inter(
                    color: Colors.white70,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
