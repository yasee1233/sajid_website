import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _projectController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _projectController.dispose();
    super.dispose();
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _launchWhatsApp({String? customMessage}) async {
    final baseUrl = "https://wa.me/917889785474";
    String url = baseUrl;
    
    if (customMessage != null) {
      final encodedMessage = Uri.encodeComponent(customMessage);
      url = "$baseUrl?text=$encodedMessage";
    }

    _launchUrl(url);
  }

  void _submitForm() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final project = _projectController.text.trim();

    if (name.isEmpty || project.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your name and project details.')),
      );
      return;
    }

    final message = "Hi Sajid Hussain,\n\n"
        "I'm interested in a quote for my project.\n"
        "Name: $name\n"
        "Email: ${email.isEmpty ? 'Not provided' : email}\n"
        "Phone: ${phone.isEmpty ? 'Not provided' : phone}\n"
        "Project Details: $project";

    _launchWhatsApp(customMessage: message);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 20),
      color: const Color(0xFF1A1A1A),
      child: Column(
        children: [
          Text(
            'CONTACT US',
            style: GoogleFonts.oswald(
              color: Colors.orange,
              fontSize: 24,
              letterSpacing: 4,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'GET IN TOUCH FOR A QUOTE',
            textAlign: TextAlign.center,
            style: GoogleFonts.oswald(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 60),
          Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Contact Info
              if (isMobile)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _buildContactInfoContent(),
                )
              else
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildContactInfoContent(),
                  ),
                ),
              if (isMobile) const SizedBox(height: 60),
              if (!isMobile) const SizedBox(width: 50),
              // Contact Form
              if (isMobile)
                _buildContactForm()
              else
                Expanded(
                  flex: 1,
                  child: _buildContactForm(),
                ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildContactInfoContent() {
    return [
      _buildInfoTile(
        icon: Icons.location_on,
        title: 'OUR LOCATION',
        subtitle: 'Smailpur, Gurha morh',
      ),
      const SizedBox(height: 30),
      _buildInfoTile(
        icon: Icons.phone,
        title: 'PHONE NUMBER',
        subtitle: '7889785474',
        onTap: () => _launchUrl('tel:7889785474'),
      ),
      const SizedBox(height: 30),
      _buildInfoTile(
        icon: Icons.email,
        title: 'EMAIL ADDRESS',
        subtitle: 'saabsajid405@gmail.com',
        onTap: () => _launchUrl('mailto:saabsajid405@gmail.com'),
      ),
      _buildInfoTile(
        icon: FontAwesomeIcons.instagram,
        title: 'INSTAGRAM',
        subtitle: '@saabsajid9',
        onTap: () => _launchUrl('https://www.instagram.com/saabsajid9/'),
      ),
      const SizedBox(height: 40),
      Text(
        'FOLLOW US',
        style: GoogleFonts.oswald(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
      const SizedBox(height: 20),
      Row(
        children: [
          _buildSocialIcon(FontAwesomeIcons.facebook, () => _launchUrl('https://www.facebook.com')),
          const SizedBox(width: 20),
          _buildSocialIcon(FontAwesomeIcons.instagram, () => _launchUrl('https://www.instagram.com/saabsajid9/')),
          const SizedBox(width: 20),
          IconButton(
            onPressed: () => _launchWhatsApp(),
            icon: const FaIcon(FontAwesomeIcons.whatsapp, color: Colors.green, size: 30),
          ),
        ],
      ),
    ];
  }

  Widget _buildContactForm() {
    return Container(
      padding: const EdgeInsets.all(40),
      color: const Color(0xFF252525),
      child: Column(
        children: [
          _buildTextField(label: 'YOUR NAME', controller: _nameController),
          const SizedBox(height: 20),
          _buildTextField(label: 'EMAIL ADDRESS', controller: _emailController),
          const SizedBox(height: 20),
          _buildTextField(label: 'PHONE NUMBER', controller: _phoneController),
          const SizedBox(height: 20),
          _buildTextField(label: 'TELL US ABOUT YOUR PROJECT', maxLines: 5, controller: _projectController),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              onPressed: _submitForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.black,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
              ),
              child: Text(
                'SEND MESSAGE',
                style: GoogleFonts.oswald(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile({required dynamic icon, required String title, required String subtitle, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: icon is IconData && icon is! FaIconData
                ? Icon(icon, color: Colors.orange, size: 28)
                : FaIcon(icon, color: Colors.orange, size: 28),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.oswald(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(dynamic icon, VoidCallback onPressed) {
    return IconButton(
      onPressed: onPressed,
      icon: icon is IconData && icon is! FaIconData
          ? Icon(icon, color: Colors.white70, size: 28)
          : FaIcon(icon, color: Colors.white70, size: 28),
    );
  }

  Widget _buildTextField({required String label, int maxLines = 1, required TextEditingController controller}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.oswald(color: Colors.white38, fontSize: 13),
        enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white10),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.orange),
        ),
        filled: true,
        fillColor: Colors.black26,
      ),
    );
  }
}
