import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1E88E5), Color(0xFF1565C0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: const [
                  Icon(Icons.info_outline, color: Colors.white, size: 70),
                  SizedBox(height: 15),
                  Text(
                    "About our System",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Empowering energy management through smart data solutions",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // BODY CONTENT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // OUR MISSION
                  _buildSectionCard(
                    title: "Our Mission",
                    icon: Icons.bolt,
                    description:
                        "At EnerManSys, our mission is to revolutionize how organizations monitor and optimize their energy usage. "
                        "We believe that intelligent data management can drive sustainability and reduce operational costs, "
                        "making energy efficiency accessible for everyone.",
                    isMobile: isMobile,
                  ),
                  const SizedBox(height: 30),

                  // OUR TEAM
                  _buildSectionCard(
                    title: "Our Team",
                    icon: Icons.people_alt_rounded,
                    description:
                        "Our dedicated team of backend (Mr. Pako), frontend (Ms. Macbeth), Database (Ms.Bonnakid) and assistant (Mr. Seth) work together to build this system that both user-friendly and powerful. "
                        "This is for our Finals Project fo this Semester",
                    isMobile: isMobile,
                  ),
                  const SizedBox(height: 30),

                  // CONTACT US
                  _buildSectionCard(
                    title: "Contact Us",
                    icon: Icons.mail_outline_rounded,
                    description:
                        "Have questions, suggestions, or need support?\nWe’d love to hear from you!\n\n"
                        "📧 Email: support@enermansys.com\n"
                        "📞 Phone: +1 (555) 123-4567\n"
                        "🌐 Website: www.enermansys.com",
                    isMobile: isMobile,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // FOOTER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 20),
              color: const Color(0xFF1565C0),
              child: const Text(
                "© 2025 EnerManSys. All Rights Reserved.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // SECTION CARD BUILDER
  static Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required String description,
    required bool isMobile,
  }) {
    return Center(
      child: Container(
        width: isMobile ? double.infinity : 800,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF1565C0), size: 50),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
