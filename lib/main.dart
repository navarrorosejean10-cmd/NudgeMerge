import 'package:flutter/material.dart';
import 'theme_service.dart'; // The Theme Controller
import 'login_page.dart';
import 'submit_grievances_page.dart'; // Plural filename
import 'my_grievances_page.dart';
import 'faq_page.dart';
import 'theme_page.dart';
import 'profile_page.dart';

void main() {
  runApp(const NudgeApp());
}

class NudgeApp extends StatelessWidget {
  const NudgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Listens to theme changes globally
    return ListenableBuilder(
      listenable: ThemeService(),
      builder: (context, child) {
        final themeColor = ThemeService().primaryColor;
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'NUdge',
          theme: ThemeData(
            primaryColor: themeColor,
            colorScheme: ColorScheme.fromSeed(seedColor: themeColor),
            useMaterial3: true,
            scaffoldBackgroundColor: const Color(0xFFF5F5F5),
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.white,
              iconTheme: IconThemeData(color: themeColor),
              titleTextStyle: TextStyle(
                  color: themeColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 20
              ),
            ),
          ),
          home: const LoginPage(),
        );
      },
    );
  }
}

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final primaryColor = ThemeService().primaryColor;
    final isWhiteTheme = primaryColor == const Color(0xFFFFFFFF);

    // DEFINE PAGES HERE so they rebuild when the theme changes
    final List<Widget> pages = [
      HomeTab(),
      const ThemePage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == 3) {
            // SHOW LOGOUT CONFIRMATION POPUP INSTEAD OF LOGGING OUT IMMEDIATELY
            _showLogoutConfirmation(context);
          } else {
            setState(() {
              _selectedIndex = index;
            });
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: isWhiteTheme ? Colors.black : primaryColor,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.brush), label: 'Theme'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: 'Log Out'),
        ],
      ),
    );
  }

  // --- LOGOUT CONFIRMATION DIALOG ---
  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // Forces user to tap a button
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.0)),
          elevation: 10,
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Wrap content height
              children: [
                const SizedBox(height: 10),

                // 1. The Icon (Blue Gradient Square with Arrow)
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF42A5F5), Color(0xFF1565C0)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.logout, // This icon matches the arrow exiting door look
                    color: Colors.white,
                    size: 40,
                  ),
                ),

                const SizedBox(height: 20),

                // 2. The Title
                const Text(
                  "Confirm Log Out",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 30),

                // 3. "Yes, log me out" Button (Gradient)
                Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF42A5F5), Color(0xFF1976D2)],
                    ),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    onPressed: () {
                      Navigator.pop(context); // Close the popup
                      // Navigate to Login Page
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginPage()),
                            (route) => false,
                      );
                    },
                    child: const Text(
                      "Yes, log me out",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // 4. "No, go back" Button (White with subtle shadow)
                Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: const Color(0xFFEEEEEE)), // Very light border
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.05),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextButton(
                    style: TextButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    onPressed: () => Navigator.pop(context), // Just close popup
                    child: const Text(
                      "No, go back",
                      style: TextStyle(
                        color: Color(0xFF42A5F5), // Light blue text
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }
}

// --- HOME DASHBOARD UI ---
class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the latest theme color
    final primaryColor = ThemeService().primaryColor;
    final isWhiteTheme = primaryColor == const Color(0xFFFFFFFF);

    Color card1Color, card2Color, card3Color;

    if (isWhiteTheme) {
      card1Color = Colors.grey[400]!;
      card2Color = Colors.grey[600]!;
      card3Color = Colors.grey[800]!;
    } else {
      card2Color = primaryColor;
      card1Color = Color.lerp(primaryColor, Colors.white, 0.4) ?? primaryColor;
      card3Color = Color.lerp(primaryColor, Colors.black, 0.3) ?? primaryColor;
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hi Jazphel!',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: isWhiteTheme ? Colors.black : primaryColor,
                        ),
                      ),
                      Text('Good Afternoon', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)],
                    ),
                    child: Icon(Icons.notifications_none, color: isWhiteTheme ? Colors.black : primaryColor),
                  )
                ],
              ),
              const SizedBox(height: 20),

              // SEARCH
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(Icons.search, color: isWhiteTheme ? Colors.grey : primaryColor),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
              const SizedBox(height: 25),

              // MAIN CARDS
              Expanded(
                child: ListView(
                  children: [
                    _buildMenuCard(
                      context,
                      title: 'Submit\nGrievance',
                      icon: Icons.upload_file,
                      color: card1Color,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SubmitGrievancePage())),
                    ),
                    const SizedBox(height: 15),
                    _buildMenuCard(
                      context,
                      title: 'My\nGrievances',
                      icon: Icons.folder_open,
                      color: card2Color,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MyGrievancesPage())),
                    ),
                    const SizedBox(height: 15),
                    _buildMenuCard(
                      context,
                      title: 'Need Help?\nFAQ\'s',
                      icon: Icons.help_outline,
                      color: card3Color,
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FaqPage())),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, {required String title, required IconData icon, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 140,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [color.withOpacity(0.9), color]),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold, height: 1.2)),
            Icon(icon, size: 60, color: Colors.white.withOpacity(0.3)),
          ],
        ),
      ),
    );
  }
}