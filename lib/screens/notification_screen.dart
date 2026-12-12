import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FF),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF7F00FF)),
        ),

        title: Text(
          "Notifications",
          style: GoogleFonts.poppins(color: Color(0xFF7F00FF), fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [
          _notificationCard(
            icon: FontAwesomeIcons.trophy,
            title: "Tournament Started",
            subtitle: "Cricket League 2026 starts today at 7 PM",
          ),

          _notificationCard(
            icon: FontAwesomeIcons.medal,
            title: "Registration Successful",
            subtitle: "You joined Badminton Smash tournament",
          ),

          _notificationCard(
            icon: FontAwesomeIcons.clock,
            title: "Match Reminder",
            subtitle: "Your match starts in 30 minutes",
          ),

          _notificationCard(
            icon: FontAwesomeIcons.star,
            title: "New Event Added",
            subtitle: "Pickleball Cup registrations are open now",
          ),
        ],
      ),
    );
  }

  Widget _notificationCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF7F00FF), Color(0xFFE100FF)]),

              borderRadius: BorderRadius.circular(18),
            ),

            child: FaIcon(icon, color: Colors.white, size: 18),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111827),
                  ),
                ),

                const SizedBox(height: 6),

                Text(subtitle, style: GoogleFonts.poppins(color: Colors.black54, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
