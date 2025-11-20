import 'dart:ui';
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
          // SIDEBAR Ni HA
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

                // MENU LIST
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
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color:
                                isSelected
                                    ? Colors.white.withOpacity(0.18)
                                    : isHovered
                                    ? Colors.white.withOpacity(0.10)
                                    : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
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
              ],
            ),
          ),

          Expanded(
            child: Column(
              children: [
                // TOP HEADER
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 18,
                  ),
                  color: Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 22,
                            backgroundColor: Color(0xFF1565C0),
                            child: Icon(
                              Icons.person,
                              size: 26,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            "Hello ${widget.name} 👋🏼",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),

                      // Sign Out
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginScreen(),
                            ),
                            (route) => false,
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1565C0),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text("Sign Out"),
                      ),
                    ],
                  ),
                ),

                // Side Bar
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
                                  _submittedData = updatedList;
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

  // Icons for sidebar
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

  //  DASHBOARD CONTENT

  Widget _buildDashboardContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),

          const Text(
            "Welcome to Energy Management System",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1565C0),
            ),
          ),
          const SizedBox(height: 5),

          const Text(
            "Monitor and manage energy data efficiently.",
            style: TextStyle(fontSize: 15, color: Colors.black54),
          ),

          const SizedBox(height: 25),

          const Text(
            "Dashboard",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 20),

          Wrap(
            spacing: 18,
            runSpacing: 18,
            children: [
              _glassKpiCard("230 V", "Voltage"),
              _glassKpiCard("1.8 A", "Current"),
              _glassKpiCard("420 W", "Power"),
              _glassKpiCard("27 °C", "Temperature"),
              _glassKpiCard("61 %", "Humidity"),
            ],
          ),

          const SizedBox(height: 35),

          // VOLTAGE CHART
          _glassChartContainer(
            title: "⚡ Voltage Over Time",
            child: SizedBox(height: 250, child: Placeholder()),
          ),

          const SizedBox(height: 30),

          // TEMPERATURE CHART
          _glassChartContainer(
            title: "🌡 Temperature Over Time",
            child: SizedBox(height: 250, child: Placeholder()),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _glassKpiCard(String value, String label) {
    return Container(
      width: 200,
      padding: const EdgeInsets.symmetric(vertical: 22),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  // GLASSY CHART CONTAINER
  Widget _glassChartContainer({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.7),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1565C0),
            ),
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }
}
