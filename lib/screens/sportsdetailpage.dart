import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../constants/app_styles.dart';
import 'success_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class SportsDetailPage extends StatefulWidget {
  final Map<String, String> data;

  const SportsDetailPage({super.key, required this.data});

  @override
  State<SportsDetailPage> createState() => _SportsDetailPageState();
}

class _SportsDetailPageState extends State<SportsDetailPage> {
  // ================= PRICE =================
  String get amount {
    switch (widget.data["sport"]) {
      case "Cricket":
        return "₹1500";
      case "Pickleball":
        return "₹800";
      case "Carrom":
        return "₹500";
      case "Badminton":
        return "₹1000";
      default:
        return "₹500";
    }
  }

  // ================= ABOUT SPORT =================
  String get aboutSport {
    switch (widget.data["sport"]) {
      case "Cricket":
        return "Cricket is one of the world's most popular team sports played with bat and ball. Experience thrilling tournaments and competitive matches.";

      case "Pickleball":
        return "Pickleball is a fast-growing paddle sport combining tennis, badminton, and table tennis with exciting gameplay.";

      case "Carrom":
        return "Carrom is a classic indoor board game requiring precision, strategy, and focus to pocket all coins before your opponent.";

      case "Badminton":
        return "Badminton is a fast-paced racket sport played with quick reflexes, agility, and powerful smashes.";

      default:
        return "Enjoy exciting sports tournaments and competitions.";
    }
  }

  final LinearGradient primaryGradient = const LinearGradient(
    colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FF),

      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 130),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // ================= HERO =================
                Stack(
                  children: [
                    Container(
                      height: 390,
                      width: double.infinity,

                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage(widget.data["img"]!),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    Container(
                      height: 390,

                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,

                          colors: [Colors.black.withOpacity(0.10), Colors.black.withOpacity(0.85)],
                        ),
                      ),
                    ),

                    // ================= TOP BAR =================
                    Positioned(
                      top: 55,
                      left: 18,
                      right: 18,

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          _glassButton(
                            icon: FontAwesomeIcons.arrowLeft,
                            onTap: () => Navigator.pop(context),
                          ),

                          _glassButton(icon: FontAwesomeIcons.heart, onTap: () {}),
                        ],
                      ),
                    ),

                    // ================= HERO CONTENT =================
                    Positioned(
                      left: 20,
                      right: 20,
                      bottom: 30,

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),

                            decoration: BoxDecoration(
                              gradient: primaryGradient,
                              borderRadius: BorderRadius.circular(30),
                            ),

                            child: Text(
                              widget.data["sport"]!,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),

                          const SizedBox(height: 18),

                          Text(
                            widget.data["title"]!,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),

                          const SizedBox(height: 14),

                          Row(
                            children: [
                              const FaIcon(
                                FontAwesomeIcons.locationDot,
                                color: Colors.white70,
                                size: 15,
                              ),

                              const SizedBox(width: 8),

                              Expanded(
                                child: Text(
                                  widget.data["venue"]!,
                                  style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ================= ABOUT TOURNAMENT =================
                _sectionTitle("About Tournament"),

                _modernCard(
                  child: Text(
                    widget.data["desc"]!,
                    style: GoogleFonts.poppins(fontSize: 15, height: 1.8, color: Colors.black87),
                  ),
                ),

                // ================= ABOUT SPORT =================
                _sectionTitle("About ${widget.data["sport"]}"),

                _modernCard(
                  child: Text(
                    aboutSport,
                    style: GoogleFonts.poppins(fontSize: 15, height: 1.8, color: Colors.black87),
                  ),
                ),

                // ================= EVENT DETAILS =================
                _sectionTitle("Event Details"),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),

                  child: Column(
                    children: [
                      _detailTile(FontAwesomeIcons.calendarDays, "Date", widget.data["date"]!),

                      const SizedBox(height: 14),

                      _detailTile(FontAwesomeIcons.clock, "Time", widget.data["time"]!),

                      const SizedBox(height: 14),

                      _detailTile(FontAwesomeIcons.locationDot, "Venue", widget.data["venue"]!),

                      const SizedBox(height: 14),

                      _detailTile(FontAwesomeIcons.indianRupeeSign, "Entry Fee", amount),
                    ],
                  ),
                ),

                const SizedBox(height: 120),
              ],
            ),
          ),

          // ================= REGISTER BUTTON =================
          Positioned(
            left: 20,
            right: 20,
            bottom: 20,

            child: Container(
              height: 60,

              decoration: BoxDecoration(
                gradient: primaryGradient,
                borderRadius: BorderRadius.circular(22),

                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.35),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: ElevatedButton(
                onPressed: () async {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: const Color(0xFF7F00FF),

                      content: Text(
                        "Processing Registration...",
                        style: AppStyles.bodyMedium.copyWith(color: Colors.white),
                      ),
                    ),
                  );

                  await Future.delayed(const Duration(seconds: 1));

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SuccessPage(
                        sport: widget.data["sport"]!,
                        team: "Individual",
                        amount: amount,
                        matchType: "Normal",
                        venue: widget.data["venue"]!,
                        date: widget.data["date"]!,
                        time: widget.data["time"]!,
                        img: widget.data["img"]!,
                      ),
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,

                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                ),

                child: Text(
                  "Register Now • $amount",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= GLASS BUTTON =================
  Widget _glassButton({required IconData icon, required VoidCallback onTap}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(18),

        border: Border.all(color: Colors.white.withOpacity(0.25)),
      ),

      child: IconButton(
        onPressed: onTap,

        icon: FaIcon(icon, color: Colors.white, size: 18),
      ),
    );
  }

  // ================= SECTION TITLE =================
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),

      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  // ================= MODERN CARD =================
  Widget _modernCard({required Widget child}) {
    return Container(
      width: double.infinity,

      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),

        border: Border.all(color: const Color(0xFFEAD7FF), width: 1.2),

        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: child,
    );
  }

  // ================= DETAIL TILE =================
  Widget _detailTile(IconData icon, String title, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),

        border: Border.all(color: const Color(0xFFEAD7FF)),

        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              gradient: primaryGradient,
              borderRadius: BorderRadius.circular(18),
            ),

            child: FaIcon(icon, color: Colors.white, size: 18),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(title, style: GoogleFonts.poppins(color: Colors.black54, fontSize: 13)),

                const SizedBox(height: 6),

                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,

                  style: GoogleFonts.poppins(
                    color: Colors.black87,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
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
