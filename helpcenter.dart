import 'package:flutter/material.dart';

class HelpCenter extends StatelessWidget {
  const HelpCenter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7E5DC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4CFC3),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF3D3D3D)),
        title: const Text(
          'Help Center',
          style: TextStyle(
            color: Color(0xFF3D3D3D),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Need help? We're here for you!",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF3D3D3D),
              ),
            ),
            SizedBox(height: 24),
            ContactInfo(
              icon: Icons.email_outlined,
              title: "Email Us",
              detail: "support@Deonsfashion.com",
            ),
            ContactInfo(
              icon: Icons.phone_outlined,
              title: "Call Us",
              detail: "+254 740091578",
            ),
            ContactInfo(
              icon: Icons.location_on_outlined,
              title: "Office Address",
              detail: "123 Westlands, Nairobi",
            ),
            ContactInfo(
              icon: Icons.access_time,
              title: "Working Hours",
              detail: "Mon - Fri: 9 AM to 6 PM",
            ),
          ],
        ),
      ),
    );
  }
}

class ContactInfo extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;

  const ContactInfo({
    super.key,
    required this.icon,
    required this.title,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          Icon(icon, color: Color(0xFFB88C73), size: 28),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF3D3D3D),
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Text(
                detail,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
