import 'package:flutter/material.dart';

class CBAE extends StatelessWidget {
  final List contactItems = [
    ContactInfo(Icons.work, 'Mission', 'College of Business Administration prepares and supports its students with functional knowledge, practical skills with suitable values, and work ethics that can compete locally and globally.', Colors.red),
    ContactInfo(Icons.remove_red_eye, 'Vision', 'College of Business Administration envisions producing quality business professionals with values.', Colors.green),
    ContactInfo(Icons.description, 'Program Description', "The Bachelor of Science in Business Administration Major in Marketing Management is a four-year program designed to produce graduates with values.  The program will equip its graduates with both technical skills and competencies of performing careers in marketing, market research, advertising and public relations that meet the needs of the fast-changing business environment.", Colors.blue),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('College of Business Administration and Entrepreneurship'),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            children: [
              SizedBox(height: 20),

              Container(
                padding: EdgeInsets.all(20),
                child: Container(
                  width: 600,
                  height: 400,
                  child: Image.network(
                    'https://grc.edu.ph/wp-content/uploads/2023/02/accountancy-1.5.-final-na-to-1.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              SizedBox(height: 20),

              ...contactItems.map((item) => _buildContactItem(item)).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactItem(ContactInfo info) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.0),
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
      ),
      child: Row(
        children: [
          // Icon container
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: info.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(info.icon, color: info.color, size: 24),
          ),
          SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(info.title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                SizedBox(height: 4),
                Text(info.value, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ContactInfo {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  ContactInfo(this.icon, this.title, this.value, this.color);
}