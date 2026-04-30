import 'package:flutter/material.dart';

class MyHome extends StatelessWidget {
  const MyHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5F7), 
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 60, bottom: 40, left: 25, right: 25),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFF9A9E), Color.fromARGB(255, 244, 189, 174)],
                  // Updated to vertical flow
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(50)),
              ),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 6),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 100,
                      backgroundImage: AssetImage('assets/profile.jpeg'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Aina Farhanah",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFC2185B),
                    ),
                  ),
                  
                  const SizedBox(height: 12), // nak bagi jarak antara nama dengan bio

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      "A passionate student who loves coding and design. Currently exploring Flutter to build beautiful, interactive apps.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFC2185B),
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // --- Info Cards Section ---
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  const SizedBox(height: 15),
                  
                  // Personal Information Card
                  _buildModernCard(
                    title: "Personal Information",
                    icon: Icons.person_pin_rounded,
                    color: Colors.pink,
                    children: [
                      _buildInfoRow(Icons.location_on, "Klang, Selangor, Malaysia"),
                      const SizedBox(height: 8),
                      _buildInfoRow(Icons.cake, "22 January 2003"),
                    ],
                  ),
                  
                  const SizedBox(height: 15),
                  
                  // Contact Card
                  _buildModernCard(
                    title: "Contact Me",
                    icon: Icons.forum_rounded,
                    color: Colors.pink,
                    children: [
                      _buildInfoRow(Icons.email, "ainafarhanah2201@gmail.com"),
                      const SizedBox(height: 8),
                      _buildInfoRow(Icons.phone, "+6014 738 7627"),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper to build the icon + text rows inside the cards
  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[600]),
        const SizedBox(width: 10),
        Text(
          text,
          style: TextStyle(
            color: Colors.grey[700],
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildModernCard({
    required String title, 
    required IconData icon,
    required Color color,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25), 
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink,
                  ),
                ),
                const SizedBox(height: 10),
                ...children, 
              ],
            ),
          ),
        ],
      ),
    );
  }
}