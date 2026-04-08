import 'package:flutter/material.dart';

class Page4 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [

                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.deepPurple,
                  child: Text("M",
                      style: TextStyle(fontSize: 30, color: Colors.white)),
                ),

                SizedBox(height: 15),

                Text("Md Sazedul Islam Chy",
                    style:
                    TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

                SizedBox(height: 20),

                info(Icons.person, "Student Name",
                    "Md Sazedul Islam Chy"),
                info(Icons.badge, "Student ID", "2210888"),
                info(Icons.email, "Email", "2210888@iub.edu.bd"),

                SizedBox(height: 10),

                info(
                    Icons.info,
                    "Bio / Story",
                    "I am a student at Independent University, Bangladesh with a strong interest in technology and app development."),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget info(IconData icon, String title, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 5)
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}