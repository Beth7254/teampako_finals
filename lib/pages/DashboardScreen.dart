import 'package:flutter/material.dart';
import 'LoginScreen.dart';
import 'about_us_page.dart';
import 'input_data_page.dart';
import 'data_page.dart';

class DashboardScreen extends StatefulWidget {
  final String name;
  final String email;

  const DashboardScreen({super.key, required this.name, required this.email});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _hoveredIndex = -1;
  int _hoveredQuickIndex = -1;
  int _selectedIndex = 0;

  List<Map<String, dynamic>> _submittedData = [];

  final List<String> _menuItems = [
    "Dashboard",
    "Input New Data",
    "Data",
    "About Us",
  ];

  @override
  Widget build(BuildContext context) {
    final bool isSmallScreen = MediaQuery.of(context).size.width < 900;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: Row(
        children: [
          // SIDEBAR
          Container(
            width: isSmallScreen ? 200 : 250,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Icon(Icons.electric_bolt, color: Colors.white, size: 50),
                const SizedBox(height: 10),
                const Text(
                  "EnerManSys",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),

                // MENU ITEMS
                Expanded(
                  child: ListView.builder(
                    itemCount: _menuItems.length,
                    itemBuilder: (context, index) {
                      final isSelected = _selectedIndex == index;
                      final isHovered = _hoveredIndex == index;
                      return MouseRegion(
                        onEnter: (_) => setState(() => _hoveredIndex = index),
                        onExit: (_) => setState(() => _hoveredIndex = -1),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 8,
                          ),
                          decoration: BoxDecoration(
                            color:
                                isSelected
                                    ? Colors.white.withOpacity(0.15)
                                    : isHovered
                                    ? Colors.white.withOpacity(0.07)
                                    : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ListTile(
                            leading: Icon(
                              _getMenuIcon(index),
                              color: Colors.white,
                            ),
                            title: Text(
                              _menuItems[index],
                              style: const TextStyle(color: Colors.white),
                            ),
                            onTap: () => setState(() => _selectedIndex = index),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // PROFILE SECTION ABOVE SIGN OUT
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 12,
                  ),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 35,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          size: 40,
                          color: Color(0xFF1565C0),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        widget.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 5),
                      Text(
                        widget.email,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),

                // SIGN OUT BUTTON NI HA!!!
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF1565C0),
                      minimumSize: const Size.fromHeight(45),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: const Icon(Icons.logout),
                    label: const Text("Sign Out"),
                  ),
                ),
              ],
            ),
          ),

          // THE MAIN CONTENT SA DASHBOARD
          Expanded(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 20,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        _menuItems[_selectedIndex],
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1565C0),
                        ),
                      ),
                    ],
                  ),
                ),

                // CONTENT AREA
                Expanded(
                  child: Center(
                    child:
                        _selectedIndex == 0
                            ? _buildDashboardContent()
                            : _selectedIndex == 1
                            ? InputDataPage(
                              onDataSubmitted: (data) {
                                setState(() {
                                  _submittedData.add(data);
                                  _selectedIndex = 2;
                                });
                              },
                            )
                            : _selectedIndex == 2
                            ? DataPage(
                              submittedData: _submittedData,
                              onUpdateData: (updatedList) {
                                setState(() {
                                  _submittedData
                                    ..clear()
                                    ..addAll(updatedList);
                                });
                              },
                            )
                            : const AboutUsPage(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getMenuIcon(int index) {
    switch (index) {
      case 0:
        return Icons.dashboard;
      case 1:
        return Icons.input_rounded;
      case 2:
        return Icons.storage;
      case 3:
        return Icons.info_outline;
      default:
        return Icons.circle;
    }
  }

  Widget _buildDashboardContent() {
    return LayoutBuilder(
      builder: (context, constraints) {
        double cardWidth =
            constraints.maxWidth < 800
                ? constraints.maxWidth / 2.4
                : constraints.maxWidth / 3.5;

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.bolt, color: Color(0xFF1565C0), size: 70),
              const SizedBox(height: 16),
              const Text(
                "Welcome to Energy Management System",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                  color: Colors.black87,
                  letterSpacing: 0.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                "Monitor and manage energy data efficiently.",
                style: TextStyle(color: Colors.black54, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "QUICK ACCESS",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                runSpacing: 20,
                children: [
                  _buildQuickAccessCard(
                    0,
                    Icons.add_chart_rounded,
                    "New Data Input",
                    "Input new readings",
                    () => setState(() => _selectedIndex = 1),
                    cardWidth,
                  ),
                  _buildQuickAccessCard(
                    1,
                    Icons.bar_chart_outlined,
                    "View Data",
                    "Check stored records",
                    () => setState(() => _selectedIndex = 2),
                    cardWidth,
                  ),
                  _buildQuickAccessCard(
                    2,
                    Icons.info_outline,
                    "About Us",
                    "Learn more about us",
                    () => setState(() => _selectedIndex = 3),
                    cardWidth,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuickAccessCard(
    int index,
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
    double width,
  ) {
    final bool isHovered = _hoveredQuickIndex == index;

    return MouseRegion(
      onEnter: (_) => setState(() => _hoveredQuickIndex = index),
      onExit: (_) => setState(() => _hoveredQuickIndex = -1),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform:
            isHovered ? (Matrix4.identity()..scale(1.05)) : Matrix4.identity(),
        curve: Curves.easeOut,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: width,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color:
                      isHovered
                          ? Colors.blueAccent.withOpacity(0.3)
                          : Colors.black.withOpacity(0.08),
                  blurRadius: isHovered ? 20 : 10,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: const Color(0xFF1565C0), size: 40),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.black54, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
