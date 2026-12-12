import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  final String name;
  final String phone;

  const ProfileScreen({super.key, required this.name, required this.phone});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isEdit = false;

  late TextEditingController nameController;
  late TextEditingController phoneController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.name);
    phoneController = TextEditingController(text: widget.phone);
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  // ================= LOGOUT DIALOG =================

  void logoutDialog() {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          backgroundColor: Colors.transparent,

          child: Container(
            padding: const EdgeInsets.all(24),

            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF1B1B2F), Color(0xFF252547)]),

              borderRadius: BorderRadius.circular(32),
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                Container(
                  height: 90,
                  width: 90,

                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF7F00FF), Color(0xFFE100FF)]),

                    borderRadius: BorderRadius.circular(30),
                  ),

                  child: const Icon(
                    FontAwesomeIcons.rightFromBracket,
                    color: Colors.white,
                    size: 34,
                  ),
                ),

                const SizedBox(height: 24),

                Text(
                  "Logout Account",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  "Are you sure want to logout from ToTo Sports?",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(color: Colors.white70, height: 1.6),
                ),

                const SizedBox(height: 28),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 52,

                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          child: Text(
                            "Cancel",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Container(
                        height: 52,

                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
                          ),

                          borderRadius: BorderRadius.circular(18),
                        ),

                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (_) => const LoginScreen()),
                              (route) => false,
                            );
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                          ),

                          child: Text(
                            "Logout",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3FF),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= TOP SECTION =================
            Stack(
              children: [
                Container(
                  height: 340,
                  width: double.infinity,

                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,

                      colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
                    ),

                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(45)),
                  ),
                ),

                Positioned(
                  top: 60,
                  left: 20,
                  right: 20,

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      _topButton(FontAwesomeIcons.arrowLeft, () => Navigator.pop(context)),

                      _topButton(isEdit ? FontAwesomeIcons.check : FontAwesomeIcons.pen, () {
                        setState(() {
                          isEdit = !isEdit;
                        });
                      }),
                    ],
                  ),
                ),

                Positioned(
                  bottom: 35,
                  left: 0,
                  right: 0,

                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 120,
                            width: 120,

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(38),

                              boxShadow: [
                                BoxShadow(color: Colors.black.withOpacity(0.18), blurRadius: 25),
                              ],
                            ),

                            child: const Icon(
                              FontAwesomeIcons.userLarge,
                              color: Color(0xFF7F00FF),
                              size: 50,
                            ),
                          ),

                          Positioned(
                            bottom: 0,
                            right: 0,

                            child: Container(
                              padding: const EdgeInsets.all(10),

                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
                                ),

                                borderRadius: BorderRadius.circular(16),

                                border: Border.all(color: Colors.white, width: 3),
                              ),

                              child: const Icon(Icons.check, color: Colors.white, size: 18),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      Text(
                        nameController.text,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),

                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: Text(
                          "ToTo Sports Player",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            // ================= MODERN GRID =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),

              child: Row(
                children: [
                  Expanded(
                    child: _modernStatCard(
                      value: "24",
                      title: "Matches",
                      icon: FontAwesomeIcons.trophy,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: _modernStatCard(
                      value: "12",
                      title: "Wins",
                      icon: FontAwesomeIcons.medal,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),

              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,

                    colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
                  ),

                  borderRadius: BorderRadius.circular(30),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.withOpacity(0.25),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: const FaIcon(FontAwesomeIcons.star, color: Colors.white, size: 22),
                    ),

                    const SizedBox(width: 18),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Player Rating",
                          style: GoogleFonts.poppins(color: Colors.white70, fontSize: 14),
                        ),

                        SizedBox(height: 6),

                        Text(
                          "4.8 / 5.0",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // ================= PROFILE DETAILS =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),

              child: Column(
                children: [
                  _profileCard(
                    icon: FontAwesomeIcons.user,
                    title: "Full Name",
                    child: isEdit ? _field(nameController) : _text(nameController.text),
                  ),

                  const SizedBox(height: 18),

                  _profileCard(
                    icon: FontAwesomeIcons.phone,
                    title: "Phone Number",
                    child: isEdit
                        ? _field(phoneController, keyboard: TextInputType.phone)
                        : _text(phoneController.text),
                  ),

                  const SizedBox(height: 18),

                  _profileCard(
                    icon: FontAwesomeIcons.trophy,
                    title: "Sports Level",
                    child: _text("Professional Player"),
                  ),

                  const SizedBox(height: 18),

                  _profileCard(
                    icon: FontAwesomeIcons.locationDot,
                    title: "Location",
                    child: _text("Tamil Nadu, India"),
                  ),

                  const SizedBox(height: 40),

                  // ================= LOGOUT BUTTON =================
                  Container(
                    width: double.infinity,
                    height: 60,

                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
                      ),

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
                      onPressed: logoutDialog,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                      ),

                      child: Text(
                        "Logout",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= TOP BUTTON =================

  Widget _topButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(16),
        ),

        child: FaIcon(icon, color: Colors.white, size: 18),
      ),
    );
  }

  // ================= MODERN GRID CARD =================

  Widget _modernStatCard({required String value, required String title, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF7F00FF), Color(0xFFE100FF)]),

              borderRadius: BorderRadius.circular(18),
            ),

            child: FaIcon(icon, color: Colors.white, size: 18),
          ),

          const SizedBox(height: 22),

          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Color(0xFF111827),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.black54,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ================= PROFILE CARD =================

  Widget _profileCard({required IconData icon, required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF7F00FF), Color(0xFFE100FF)]),

              borderRadius: BorderRadius.circular(18),
            ),

            child: FaIcon(icon, color: Colors.white, size: 18),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(title, style: GoogleFonts.poppins(color: Colors.black54, fontSize: 13)),

                const SizedBox(height: 10),

                child,
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= TEXT =================

  Widget _text(String value) {
    return Text(
      value,
      style: GoogleFonts.poppins(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: Color(0xFF111827),
      ),
    );
  }

  // ================= FIELD =================

  Widget _field(TextEditingController controller, {TextInputType keyboard = TextInputType.text}) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,

      style: GoogleFonts.poppins(color: Color(0xFF111827), fontWeight: FontWeight.w600),

      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFF5F2FF),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: const BorderSide(color: Color(0xFFE9D5FF), width: 1.5),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: const BorderSide(color: Color(0xFF7F00FF), width: 2),
        ),

        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }
}
