import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class SuccessPage extends StatefulWidget {
  final String sport;
  final String team;
  final String amount;
  final String matchType;
  final String venue;
  final String date;
  final String time;
  final String img;

  const SuccessPage({
    super.key,
    required this.sport,
    required this.team,
    required this.amount,
    required this.matchType,
    required this.venue,
    required this.date,
    required this.time,
    required this.img,
  });

  @override
  State<SuccessPage> createState() => _SuccessPageState();
}

class _SuccessPageState extends State<SuccessPage> {
  final TextEditingController phoneController = TextEditingController();

  String selectedTeam = "";
  String selectedDistrict = "Chennai";

  final LinearGradient primaryGradient = const LinearGradient(
    colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ================= TEAMS =================

  final List<String> cricketTeams = [
    "Erode Eagles",
    "Chennai Titans",
    "Coimbatore Kings",
    "Madurai Warriors",
  ];

  final List<String> pickleballTeams = ["Paddle Kings", "Court Warriors", "Spin Smashers"];

  final List<String> carromTeams = ["Pocket Masters", "Queen Strikers", "Board Kings"];

  final List<String> badmintonTeams = ["Shuttle Stars", "Rapid Racquets", "Smash Bros"];

  final List<String> districts = ["Chennai", "Coimbatore", "Erode", "Madurai"];

  final Map<String, String> districtCodes = {
    "Chennai": "044",
    "Coimbatore": "0422",
    "Erode": "0424",
    "Madurai": "0452",
  };

  List<String> get teams {
    switch (widget.sport) {
      case "Cricket":
        return cricketTeams;

      case "Pickleball":
        return pickleballTeams;

      case "Carrom":
        return carromTeams;

      case "Badminton":
        return badmintonTeams;

      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FF),

      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 120),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // ================= HERO =================
                Stack(
                  children: [
                    Container(
                      height: 340,
                      width: double.infinity,

                      decoration: BoxDecoration(
                        image: DecorationImage(image: NetworkImage(widget.img), fit: BoxFit.cover),
                      ),
                    ),

                    Container(
                      height: 340,

                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,

                          colors: [Colors.black.withOpacity(0.15), Colors.black.withOpacity(0.85)],
                        ),
                      ),
                    ),

                    Positioned(
                      top: 55,
                      left: 18,
                      right: 18,

                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          _topButton(FontAwesomeIcons.arrowLeft, () => Navigator.pop(context)),

                          _topButton(FontAwesomeIcons.trophy, () {}),
                        ],
                      ),
                    ),

                    Positioned(
                      bottom: 28,
                      left: 20,
                      right: 20,

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),

                            decoration: BoxDecoration(
                              gradient: primaryGradient,
                              borderRadius: BorderRadius.circular(30),
                            ),

                            child: Text(
                              widget.sport,
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(height: 18),

                          Text(
                            "Complete Your\nRegistration",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 30,
                              height: 1.2,
                              fontWeight: FontWeight.bold,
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
                                  widget.venue,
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

                // ================= TOURNAMENT DETAILS =================
                _sectionTitle("Tournament Details"),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),

                  child: Column(
                    children: [
                      _modernDetailTile(FontAwesomeIcons.calendarDays, "Date", widget.date),

                      const SizedBox(height: 14),

                      _modernDetailTile(FontAwesomeIcons.clock, "Time", widget.time),

                      const SizedBox(height: 14),

                      _modernDetailTile(FontAwesomeIcons.locationDot, "Venue", widget.venue),

                      const SizedBox(height: 14),

                      _modernDetailTile(
                        FontAwesomeIcons.indianRupeeSign,
                        "Entry Fee",
                        widget.amount,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // ================= TEAM =================
                _sectionTitle("Select Team"),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),

                  child: _glassCard(
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedTeam.isEmpty ? null : selectedTeam,

                        isExpanded: true,

                        dropdownColor: Colors.white,

                        hint: Text(
                          "Choose Team",
                          style: GoogleFonts.poppins(color: Colors.black45),
                        ),

                        icon: const FaIcon(
                          FontAwesomeIcons.angleDown,
                          size: 14,
                          color: Color(0xFF7F00FF),
                        ),

                        items: teams.map((team) {
                          return DropdownMenuItem(value: team, child: Text(team));
                        }).toList(),

                        onChanged: (value) {
                          setState(() {
                            selectedTeam = value!;
                          });
                        },
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ================= DISTRICT =================
                _sectionTitle("Select District"),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),

                  child: _glassCard(
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedDistrict,

                        isExpanded: true,

                        dropdownColor: Colors.white,

                        icon: const FaIcon(
                          FontAwesomeIcons.angleDown,
                          size: 14,
                          color: Color(0xFF7F00FF),
                        ),

                        items: districts.map((district) {
                          return DropdownMenuItem(value: district, child: Text(district));
                        }).toList(),

                        onChanged: (value) {
                          setState(() {
                            selectedDistrict = value!;
                          });
                        },
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ================= MOBILE =================
                _sectionTitle("Mobile Number"),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),

                  child: Row(
                    children: [
                      Container(
                        height: 60,
                        padding: const EdgeInsets.symmetric(horizontal: 20),

                        decoration: BoxDecoration(
                          gradient: primaryGradient,
                          borderRadius: BorderRadius.circular(18),

                          boxShadow: [
                            BoxShadow(color: Colors.purple.withOpacity(0.2), blurRadius: 10),
                          ],
                        ),

                        child: Center(
                          child: Text(
                            districtCodes[selectedDistrict]!,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),

                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10),
                            ],
                          ),

                          child: TextField(
                            controller: phoneController,
                            keyboardType: TextInputType.phone,

                            decoration: InputDecoration(
                              hintText: "Enter Mobile Number",

                              hintStyle: GoogleFonts.poppins(color: Colors.black45),

                              prefixIcon: Container(
                                margin: const EdgeInsets.all(10),

                                decoration: BoxDecoration(
                                  gradient: primaryGradient,
                                  borderRadius: BorderRadius.circular(12),
                                ),

                                child: const Icon(Icons.phone, color: Colors.white, size: 20),
                              ),

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(18),
                                borderSide: BorderSide.none,
                              ),

                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(18),
                                borderSide: BorderSide.none,
                              ),

                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(18),

                                borderSide: const BorderSide(color: Color(0xFF7F00FF), width: 1.5),
                              ),

                              filled: true,
                              fillColor: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 140),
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
                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.3),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: ElevatedButton(
                onPressed: () {
                  if (selectedTeam.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please Select Team"),
                        backgroundColor: Colors.red,
                      ),
                    );

                    return;
                  }

                  if (phoneController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Enter Mobile Number"),
                        backgroundColor: Colors.red,
                      ),
                    );

                    return;
                  }

                  showDialog(
                    context: context,

                    builder: (_) {
                      return Dialog(
                        backgroundColor: Colors.transparent,

                        child: Container(
                          padding: const EdgeInsets.all(24),

                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
                            ),

                            borderRadius: BorderRadius.circular(30),
                          ),

                          child: Column(
                            mainAxisSize: MainAxisSize.min,

                            children: [
                              Container(
                                height: 90,
                                width: 90,

                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.15),
                                  shape: BoxShape.circle,
                                ),

                                child: const Icon(
                                  Icons.check_circle,
                                  color: Colors.white,
                                  size: 60,
                                ),
                              ),

                              const SizedBox(height: 24),

                              Text(
                                "Registration Successful",
                                textAlign: TextAlign.center,

                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 12),

                              Text(
                                "$selectedTeam joined successfully for ${widget.sport}",
                                textAlign: TextAlign.center,

                                style: GoogleFonts.poppins(color: Colors.white70, height: 1.5),
                              ),

                              const SizedBox(height: 28),

                              SizedBox(
                                width: double.infinity,
                                height: 54,

                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.popUntil(context, (route) => route.isFirst);
                                  },

                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,

                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                  ),

                                  child: Text(
                                    "Done",
                                    style: GoogleFonts.poppins(
                                      color: Color(0xFF7F00FF),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,

                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),

                child: Text(
                  "Register Now",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= TOP BUTTON =================

  Widget _topButton(IconData icon, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
      ),

      child: IconButton(
        onPressed: onTap,

        icon: FaIcon(icon, color: Colors.white, size: 18),
      ),
    );
  }

  // ================= TITLE =================

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),

      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  // ================= GLASS CARD =================

  Widget _glassCard({required Widget child}) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(horizontal: 18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),

        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
      ),

      child: child,
    );
  }

  // ================= DETAIL TILE =================

  Widget _modernDetailTile(IconData icon, String title, String value) {
    return Container(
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
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.black87,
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
