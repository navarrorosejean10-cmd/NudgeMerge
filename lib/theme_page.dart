import 'package:flutter/material.dart';
import 'theme_service.dart';

class ThemePage extends StatelessWidget {
  const ThemePage({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. LISTEN TO CHANGES: This ensures the checkmark updates INSTANTLY
    return ListenableBuilder(
      listenable: ThemeService(),
      builder: (context, child) {

        // Get the current color to determine what is checked
        final currentColor = ThemeService().primaryColor;

        // The exact 8 colors
        final List<Color> themeColors = [
          const Color(0xFFFFFFFF), // White
          const Color(0xFF42A5F5), // Light Blue
          const Color(0xFF37474F), // Dark Grey
          const Color(0xFFC62828), // Red
          const Color(0xFF43A047), // Green
          const Color(0xFF00695C), // Teal
          const Color(0xFF1565C0), // Royal Blue
          const Color(0xFF26C6DA), // Cyan
        ];

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: currentColor == const Color(0xFFFFFFFF) ? Colors.black : currentColor),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.notifications_outlined, color: currentColor == const Color(0xFFFFFFFF) ? Colors.black : currentColor)
              )
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                // HEADER
                SizedBox(
                  height: 100,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      const Positioned(
                        top: 0,
                        right: 40,
                        child: Text(
                          "Theme",
                          style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Color(0xFFF5F5F5)),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        left: 0,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Customize Theme",
                              style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: currentColor == const Color(0xFFFFFFFF) ? Colors.black : currentColor
                              ),
                            ),
                            Text(
                              "Personalize your experience!",
                              style: TextStyle(color: Colors.grey[600], fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // GRID OF COLORS
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 1.4,
                    ),
                    itemCount: themeColors.length,
                    itemBuilder: (context, index) {
                      final color = themeColors[index];
                      final isSelected = currentColor.value == color.value;
                      final isWhiteCard = color == const Color(0xFFFFFFFF);

                      return GestureDetector(
                        onTap: () {
                          // Change color and triggering the rebuild
                          ThemeService().changeColor(color);
                        },
                        child: _buildThemeCard(color, isSelected, isWhiteCard),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildThemeCard(Color color, bool isSelected, bool isWhiteCard) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        border: isSelected
            ? Border.all(color: isWhiteCard ? Colors.blue : color, width: 3)
            : (isWhiteCard ? Border.all(color: Colors.grey.shade300) : null),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 15,
            left: 10,
            right: 40,
            child: Container(
              height: 12,
              decoration: BoxDecoration(
                color: isWhiteCard ? Colors.blue : Colors.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          Positioned(
            bottom: 12,
            right: 10,
            child: Container(
              width: 15,
              height: 15,
              decoration: BoxDecoration(
                color: isWhiteCard ? Colors.blue : Colors.white.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
          if (isSelected)
            Center(
              child: Icon(
                  Icons.check,
                  color: isWhiteCard ? Colors.grey[300] : Colors.white.withOpacity(0.8),
                  size: 50
              ),
            ),
        ],
      ),
    );
  }
}