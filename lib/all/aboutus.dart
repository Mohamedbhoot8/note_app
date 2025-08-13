import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Us"),
        backgroundColor:const Color.fromARGB(255, 107, 171, 223),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            const Text(
              "Who Are We?",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 107, 171, 223),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "We are a passionate team dedicated to building elegant and efficient mobile solutions using Flutter. Our mission is to simplify your digital experience and bring your ideas to life.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 30),

            // Our Mission
            const Text(
              "Our Mission",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 107, 171, 223),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "To empower users and businesses through innovative, user-friendly, and scalable mobile applications that make a difference.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 30),

            // Why Choose Us
            const Text(
              "Why Choose Us?",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 107, 171, 223),
              ),
            ),
            const SizedBox(height: 20),
            Column(
              children: [
                _buildFeatureTile(
                  icon: FontAwesomeIcons.mobileScreenButton,
                  title: "Modern Flutter Apps",
                  subtitle: "Built with the latest Flutter tech stack.",
                ),
                _buildFeatureTile(
                  icon: FontAwesomeIcons.bolt,
                  title: "Fast Performance",
                  subtitle: "We optimize for speed and smooth UX.",
                ),
                _buildFeatureTile(
                  icon: FontAwesomeIcons.shieldHalved,
                  title: "Secure & Reliable",
                  subtitle: "Data and user privacy is a top priority.",
                ),
                _buildFeatureTile(
                  icon: FontAwesomeIcons.handshake,
                  title: "Great Support",
                  subtitle: "We stay connected with our users.",
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Footer
            const Center(
              child: Text(
                "© 2025 Mohamed. All rights reserved.",
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 2,
      child: ListTile(
        leading: Icon(icon, color: Colors.teal[600], size: 28),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
