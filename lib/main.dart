import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Profile',
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // Skill Chip Widget
  Widget skillChip(String text) {
    return Chip(
      label: Text(text),
      backgroundColor: Colors.white,
      labelStyle: GoogleFonts.poppins(
        color: Colors.deepPurple,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  // Info Tile Widget
  Widget infoTile(IconData icon, String text) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            // ================= HEADER SECTION =================
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [

                // Background Image
                Container(
                  height: 300,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/background.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // Dark Overlay
                Container(
                  height: 300,
                  color: Colors.black.withOpacity(0.4),
                ),

                // Title
                Positioned(
                  top: 80,
                  child: Text(
                    "MY PROFILE",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),

                // Floating Profile Image
                Positioned(
                  bottom: -40,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const CircleAvatar(
                      radius: 75,
                      backgroundImage:
                          AssetImage('assets/profile.jpg'),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 80),

            // ================= MAIN CARD =================
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF6A11CB),
                      Color(0xFF2575FC),
                    ],
                  ),

                  borderRadius: BorderRadius.circular(30),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: Column(
                  children: [

                    // NAME
                    Text(
                      "Nurul Atiqah Binti Md Isa",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // COURSE
                    Text(
                      "Bachelor of Software Engineering\nUniversiti Pendidikan Sultan Idris (UPSI)",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        color: Colors.white70,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // INFO SECTION
                    infoTile(Icons.cake, "20 March 2003"),

                    infoTile(
                      Icons.location_on,
                      "Johor, Malaysia",
                    ),

                    infoTile(
                      Icons.email,
                      "atiqahisa203@gmail.com",
                    ),

                    infoTile(
                      Icons.phone,
                      "017-7200382",
                    ),

                    infoTile(
                      Icons.camera_alt,
                      "Instagram: @ateeqaaheesa",
                    ),

                    infoTile(
                      Icons.facebook,
                      "Facebook: Nurul Atiqah",
                    ),

                    const SizedBox(height: 25),

                    
                    // BIO
                    Text(
                      "A passionate Software Engineering student who loves technology, creativity, and self development while striving for success in both dunya and akhirah.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        height: 1.6,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // ISLAMIC QUOTE
                    Container(
                      padding: const EdgeInsets.all(18),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Column(
                        children: [

                          Icon(
                            Icons.format_quote,
                            color: Colors.white.withOpacity(0.8),
                            size: 40,
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "\"Indeed, with hardship comes ease.\"",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontStyle: FontStyle.italic,
                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "Surah Ash-Sharh 94:6",
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // MOTIVATION TEXT
                    Text(
                      "✨ Keep learning, keep growing and trust Allah's plan ✨",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}