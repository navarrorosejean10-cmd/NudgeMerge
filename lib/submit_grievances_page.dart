import 'package:flutter/material.dart';

class SubmitGrievancePage extends StatefulWidget {
  const SubmitGrievancePage({super.key});

  @override
  State<SubmitGrievancePage> createState() => _SubmitGrievancePageState();
}

class _SubmitGrievancePageState extends State<SubmitGrievancePage> {
  // Controllers to store what the user types
  // I added default text, but you can now edit it!
  final TextEditingController _nameController = TextEditingController(text: "Jazphel Zion C. Villena");
  final TextEditingController _emailController = TextEditingController(text: "jcvillena.students@nu.ph");
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  // Default values
  String _selectedCategory = 'Academic';
  String _selectedUrgency = 'Low';
  bool _isCertified = false;

  final List<String> _categories = ['Academic', 'Facility', 'Finance', 'Student Welfare', 'Others'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("NUdge", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.blue),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_outlined))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Submit a Grievance",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1565C0)),
            ),
            const Text("List down all the details below", style: TextStyle(color: Colors.grey)),

            const SizedBox(height: 20),

            // 1. Name Field (Now Editable!)
            _buildLabel("Name*"),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
            ),

            const SizedBox(height: 15),

            // 2. Email Field (Now Editable!)
            _buildLabel("Email*"),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
            ),

            const SizedBox(height: 15),

            // 3. Type of Concern Dropdown
            _buildLabel("Type of Concern*"),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(4), // Matching default OutlineInputBorder look
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: _selectedCategory,
                  items: _categories.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    setState(() {
                      _selectedCategory = newValue!;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 15),

            // 4. Short Title
            _buildLabel("Short Title*"),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                hintText: "Ex: Broken Chairs in the Auditorium",
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
            ),

            const SizedBox(height: 15),

            // 5. Description
            _buildLabel("Description*"),
            TextField(
              controller: _descController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: "Please describe who, what, when, where...",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            // 6. Attachments Placeholder
            _buildLabel("Attachments (JPG, PNG, PDF)"),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade400)
              ),
              child: Row(
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300], foregroundColor: Colors.black),
                    child: const Text("Choose File"),
                  ),
                  const SizedBox(width: 10),
                  const Text("No file chosen", style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 7. Perceived Urgency
            _buildLabel("Perceived Urgency*"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildUrgencyButton("Low", Colors.green),
                _buildUrgencyButton("Medium", Colors.orange),
                _buildUrgencyButton("High", Colors.red),
              ],
            ),

            const SizedBox(height: 20),

            // 8. Certification Checkbox
            Row(
              children: [
                Checkbox(
                    value: _isCertified,
                    onChanged: (val) {
                      setState(() {
                        _isCertified = val!;
                      });
                    }
                ),
                const Expanded(child: Text("I certify that the information is true and accurate", style: TextStyle(fontSize: 12))),
              ],
            ),

            const SizedBox(height: 20),

            // 9. Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Logic to submit goes here
                      // Example of how to access the new editable fields:
                      print("Name: ${_nameController.text}");
                      print("Email: ${_emailController.text}");

                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Grievance Submitted!")));
                      Navigator.pop(context); // Go back to dashboard
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text("Submit Complaint"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey[300],
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: const Text("Save Draft"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Helper for Labels
  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
    );
  }

  // Helper for Urgency Buttons
  Widget _buildUrgencyButton(String level, Color color) {
    bool isSelected = _selectedUrgency == level;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedUrgency = level;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.2) : Colors.grey[100],
          border: Border.all(color: isSelected ? color : Colors.grey.shade300, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
            level,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? color : Colors.grey
            )
        ),
      ),
    );
  }
}