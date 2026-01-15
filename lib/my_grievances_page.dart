import 'package:flutter/material.dart';

class MyGrievancesPage extends StatelessWidget {
  const MyGrievancesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5), // Light background
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.blue),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_outlined, color: Colors.blue)
          )
        ],
      ),
      body: Stack(
        children: [
          // Main Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                const SizedBox(height: 10),
                const Text(
                  "My Grievances",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1565C0)
                  ),
                ),
                const Text(
                  "View, track, or clarify submitted grievances",
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 20),

                // List of Cards
                Expanded(
                  child: ListView(
                    children: [
                      _buildGrievanceCard(
                        id: "NU-2001",
                        date: "10/10/2025",
                        category: "Facilities",
                        urgency: "High",
                        status: "Resolved",
                      ),
                      _buildGrievanceCard(
                        id: "NU-2002",
                        date: "09/10/2025",
                        category: "Academics",
                        urgency: "Low",
                        status: "Pending",
                      ),
                      _buildGrievanceCard(
                        id: "NU-2003",
                        date: "12/30/2024",
                        category: "Accounting",
                        urgency: "Low",
                        status: "In Progress",
                      ),
                      const SizedBox(height: 80), // Space for bottom button
                    ],
                  ),
                ),
              ],
            ),
          ),

          // "See Drafts" Button (Floating at bottom right)
          Positioned(
            bottom: 20,
            right: 20,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[300],
                foregroundColor: Colors.black54,
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
              ),
              child: const Text("See Drafts"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrievanceCard({
    required String id,
    required String date,
    required String category,
    required String urgency,
    required String status,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: ID and Status Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Grievance ID: #$id",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF1565C0),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("Status:", style: TextStyle(fontSize: 12, color: Colors.black54)),
                  const SizedBox(height: 4),
                  _buildStatusBadge(status),
                ],
              )
            ],
          ),

          const SizedBox(height: 10),

          // Date Row
          Row(
            children: [
              const SizedBox(width: 80, child: Text("Date:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
              Text(date, style: const TextStyle(fontSize: 13)),
            ],
          ),
          const SizedBox(height: 5),

          // Category Row
          Row(
            children: [
              const SizedBox(width: 80, child: Text("Category:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
              Text(category, style: const TextStyle(fontSize: 13)),
            ],
          ),
          const SizedBox(height: 5),

          // Urgency Row
          Row(
            children: [
              const SizedBox(width: 80, child: Text("Urgency:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
              _buildUrgencyBadge(urgency),
            ],
          ),

          const SizedBox(height: 15),
          const Divider(color: Colors.grey),
          const SizedBox(height: 5),

          // Bottom Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _buildActionLink("View"),
              const SizedBox(width: 15),
              _buildActionLink("Clarify"),
              const SizedBox(width: 15),
              _buildActionLink("Appeal"),
              const SizedBox(width: 15),
              _buildActionLink("Download"),
            ],
          )
        ],
      ),
    );
  }

  // Helper for Status Badge (Green/Purple/Orange)
  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;

    switch (status) {
      case "Resolved":
        bgColor = const Color(0xFFC8E6C9); // Light Green
        textColor = const Color(0xFF2E7D32); // Dark Green
        break;
      case "Pending":
        bgColor = const Color(0xFFE1BEE7); // Light Purple
        textColor = const Color(0xFF7B1FA2); // Dark Purple
        break;
      case "In Progress":
        bgColor = const Color(0xFFFFE0B2); // Light Orange
        textColor = const Color(0xFFF57C00); // Dark Orange
        break;
      default:
        bgColor = Colors.grey[200]!;
        textColor = Colors.black;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status,
        style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }

  // Helper for Urgency Badge (Red/Yellow)
  Widget _buildUrgencyBadge(String urgency) {
    Color bgColor;
    Color textColor;

    if (urgency == "High") {
      bgColor = const Color(0xFFFFCDD2); // Light Red
      textColor = const Color(0xFFC62828); // Dark Red
    } else {
      bgColor = const Color(0xFFFFF9C4); // Light Yellow
      textColor = const Color(0xFFFBC02D); // Dark Yellow
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        urgency,
        style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 11),
      ),
    );
  }

  // Helper for text links
  Widget _buildActionLink(String text) {
    return GestureDetector(
      onTap: () {},
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.blue,
          fontSize: 11,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}