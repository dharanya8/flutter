import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:untitled1/screens/login_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/sportsdetailpage.dart';
import 'notification_screen.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  final String name;
  final String phone;

  const HomeScreen({super.key, required this.name, required this.phone});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int index = 0;
  String selected = "All";

  final TextEditingController searchController = TextEditingController();
  bool showSearch = false;

  final List<Map<String, String>> matches = [
    {
      "sport": "Cricket",
      "title": "Cricket League 2026",
      "desc": "Professional cricket tournament",
      "date": "15 Aug 2026",
      "time": "7:00 PM",
      "venue": "Chepauk Stadium",
      "price": "45 / Team",
      "img": "https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?w=1200",
    },
    {
      "sport": "Pickleball",
      "title": "Pickleball Cup",
      "desc": "Fast growing indoor sports event",
      "date": "20 Aug 2026",
      "time": "5:00 PM",
      "venue": "SDAT Arena",
      "price": "20 / Player",
      "img": "https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=1200",
    },
    {
      "sport": "Carrom",
      "title": "Carrom Masters",
      "desc": "Indoor championship tournament",
      "date": "25 Aug 2026",
      "time": "4:00 PM",
      "venue": "Nehru Indoor Stadium",
      "price": "10 / Entry",
      "img":
          "https://5.imimg.com/data5/IH/RX/IU/SELLER-8531375/2-inch-border-carrom-board-1000x1000.jpg",
    },
    {
      "sport": "Badminton",
      "title": "Badminton Smash",
      "desc": "Elite badminton championship",
      "date": "28 Aug 2026",
      "time": "6:00 PM",
      "venue": "Jawaharlal Stadium",
      "price": "25 / Player",
      "img": "https://images.unsplash.com/photo-1626224583764-f87db24ac4ea?w=1200",
    },
  ];

  List<Map<String, String>> get filtered {
    if (selected == "All") {
      return matches;
    } else {
      return matches.where((e) => e["sport"] == selected).toList();
    }
  }

  List<Map<String, String>> get searchedMatches {
    List<Map<String, String>> list = filtered;

    if (searchController.text.isEmpty) {
      return list;
    }

    return list.where((item) {
      return item["sport"]!.toLowerCase().contains(searchController.text.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5FF),

      drawer: Drawer(
        backgroundColor: const Color(0xFFF8F5FF),

        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 70, left: 20, right: 20, bottom: 30),

                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF7F00FF), Color(0xFFE100FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(35),
                    bottomRight: Radius.circular(35),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 75,
                      width: 75,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),

                        boxShadow: [
                          BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 20),
                        ],
                      ),

                      child: const Icon(FontAwesomeIcons.user, color: Color(0xFF7F00FF), size: 32),
                    ),

                    const SizedBox(height: 18),

                    Text(
                      "ToTo Sports",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      widget.name,
                      style: GoogleFonts.poppins(color: Colors.white70, fontSize: 15),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              _modernDrawerTile(
                icon: FontAwesomeIcons.house,
                title: "Home",
                iconGradient: const LinearGradient(colors: [Color(0xFF7F00FF), Color(0xFFE100FF)]),
                onTap: () {
                  Navigator.pop(context);
                },
              ),

              _modernDrawerTile(
                icon: FontAwesomeIcons.userLarge,
                title: "Profile",
                iconGradient: const LinearGradient(colors: [Color(0xFF7F00FF), Color(0xFFE100FF)]),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProfileScreen(name: widget.name, phone: widget.phone),
                    ),
                  );
                },
              ),

              _modernDrawerTile(
                icon: FontAwesomeIcons.rightFromBracket,
                title: "Logout",
                iconGradient: const LinearGradient(colors: [Color(0xFFFF416C), Color(0xFFFF4B2B)]),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
                },
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(FontAwesomeIcons.bars, color: Color(0xFF7F00FF)),

            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "ToTo Sports",
              style: GoogleFonts.pacifico(
                color: Color(0xFF7F00FF),
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),

            Text(
              "Welcome ${widget.name}",
              style: GoogleFonts.poppins(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationScreen()),
              );
            },

            icon: const Icon(FontAwesomeIcons.bell, color: Color(0xFF7F00FF)),
          ),
        ],
      ),

      body: Column(
        children: [
          if (showSearch)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

              child: TextField(
                controller: searchController,

                onChanged: (value) {
                  setState(() {});
                },

                decoration: InputDecoration(
                  hintText: "Search sports...",

                  prefixIcon: const Icon(FontAwesomeIcons.magnifyingGlass),

                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),

                    child: Container(
                      height: 220,
                      width: double.infinity,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),

                        image: const DecorationImage(
                          image: NetworkImage(
                            "https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?w=1200",
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),

                      child: Container(
                        padding: const EdgeInsets.all(22),

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),

                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,

                            colors: [Colors.black.withOpacity(0.1), Colors.black.withOpacity(0.75)],
                          ),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,

                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),

                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(30),
                              ),

                              child: Text(
                                "LIVE NOW",
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                            ),

                            const SizedBox(height: 16),

                            Text(
                              "Play Like A\nChampion",
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 30,
                                height: 1.2,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),

                    child: Text(
                      "Explore Sports",
                      style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    height: 110,

                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 10),

                      children: [
                        _sportItem(FontAwesomeIcons.baseballBatBall, "Cricket"),
                        _sportItem(FontAwesomeIcons.tableTennisPaddleBall, "Pickleball"),
                        _sportItem(FontAwesomeIcons.gamepad, "Carrom"),
                        _sportItem(FontAwesomeIcons.tableTennisPaddleBall, "Badminton"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    height: 50,

                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 10),

                      children: [
                        _chip("All"),
                        _chip("Cricket"),
                        _chip("Pickleball"),
                        _chip("Carrom"),
                        _chip("Badminton"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  Column(
                    children: searchedMatches.map((item) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(28),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 12,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),

                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),

                              child: Image.network(
                                item["img"]!,
                                height: 220,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(20),

                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 14,
                                      vertical: 7,
                                    ),

                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF3E8FF),
                                      borderRadius: BorderRadius.circular(30),
                                    ),

                                    child: Text(
                                      item["sport"]!,
                                      style: GoogleFonts.poppins(
                                        color: Color(0xFF7F00FF),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 14),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                    children: [
                                      Expanded(
                                        child: Text(
                                          item["title"]!,
                                          style: GoogleFonts.poppins(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),

                                      Text(
                                        item["price"]!,
                                        style: GoogleFonts.poppins(
                                          color: Color(0xFF7F00FF),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 10),

                                  Text(
                                    item["desc"]!,
                                    style: GoogleFonts.poppins(color: Colors.black54, fontSize: 15),
                                  ),

                                  const SizedBox(height: 20),

                                  _row(FontAwesomeIcons.calendarDays, item["date"]!),

                                  const SizedBox(height: 12),

                                  _row(FontAwesomeIcons.clock, item["time"]!),

                                  const SizedBox(height: 12),

                                  _row(FontAwesomeIcons.locationDot, item["venue"]!),

                                  const SizedBox(height: 24),

                                  SizedBox(
                                    width: double.infinity,
                                    height: 55,

                                    child: ElevatedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => SportsDetailPage(data: item),
                                          ),
                                        );
                                      },

                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF7F00FF),

                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(18),
                                        ),
                                      ),

                                      child: Text(
                                        "Register Now",
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        backgroundColor: Colors.white,

        selectedItemColor: const Color(0xFF7F00FF),
        unselectedItemColor: Colors.black45,

        onTap: (i) {
          setState(() {
            index = i;

            if (i == 1) {
              showSearch = !showSearch;
            }
          });

          if (i == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileScreen(name: widget.name, phone: widget.phone),
              ),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.house), label: "Home"),

          BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.magnifyingGlass), label: "Explore"),

          BottomNavigationBarItem(icon: Icon(FontAwesomeIcons.user), label: "Profile"),
        ],
      ),
    );
  }

  Widget _sportItem(IconData icon, String text) {
    return Container(
      width: 95,
      margin: const EdgeInsets.symmetric(horizontal: 8),

      child: Column(
        children: [
          Container(
            height: 65,
            width: 65,

            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF7F00FF), Color(0xFFE100FF)]),

              borderRadius: BorderRadius.circular(22),

              boxShadow: [BoxShadow(color: Colors.purple.withOpacity(0.2), blurRadius: 10)],
            ),

            child: Icon(icon, color: Colors.white, size: 28),
          ),

          const SizedBox(height: 10),

          Text(text, style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _chip(String text) {
    final bool isSelected = selected == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selected = text;
        });
      },

      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),

        padding: const EdgeInsets.all(2), // BORDER THICKNESS

        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Color(0xFF7F00FF), Color(0xFFE100FF)]),

          borderRadius: BorderRadius.circular(30),
        ),

        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

          decoration: BoxDecoration(
            gradient: isSelected
                ? const LinearGradient(colors: [Color(0xFF7F00FF), Color(0xFFE100FF)])
                : null,

            color: isSelected ? null : Colors.white,

            borderRadius: BorderRadius.circular(28),

            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
          ),

          child: Center(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                color: isSelected ? Colors.white : const Color(0xFF7F00FF),

                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),

          decoration: BoxDecoration(
            color: const Color(0xFFF3E8FF),
            borderRadius: BorderRadius.circular(14),
          ),

          child: Icon(icon, color: const Color(0xFF7F00FF), size: 18),
        ),

        const SizedBox(width: 14),

        Expanded(
          child: Text(text, style: GoogleFonts.poppins(fontSize: 15, color: Colors.black54)),
        ),
      ],
    );
  }

  Widget _modernDrawerTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color color = const Color(0xFF111827),
    LinearGradient? iconGradient,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),

      child: Material(
        color: Colors.transparent,

        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,

          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),

              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
            ),

            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),

                  decoration: BoxDecoration(
                    gradient: iconGradient,
                    color: iconGradient == null ? color.withOpacity(0.08) : null,
                    borderRadius: BorderRadius.circular(14),
                  ),

                  child: FaIcon(icon, color: Colors.white, size: 20),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.poppins(
                      color: color,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                Icon(FontAwesomeIcons.angleRight, color: Colors.black.withOpacity(0.3), size: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
