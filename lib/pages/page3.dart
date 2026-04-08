import 'package:flutter/material.dart';

class Page3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F6FA),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Title
              Text("My Cards",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

              SizedBox(height: 20),

              // Card UI
              Container(
                height: 180,
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.black, Colors.blueGrey],
                  ),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3))
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.credit_card, color: Colors.white),
                    Spacer(),
                    Text("4567 **** **** 1234",
                        style: TextStyle(color: Colors.white, fontSize: 18)),
                    SizedBox(height: 10),
                    Text("Md Sazedul Islam Chy",
                        style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),

              SizedBox(height: 25),

              // 🔥 NEW SECTION
              Text("Card Options",
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),

              SizedBox(height: 10),

              option(Icons.info, "Details"),
              option(Icons.lock, "Block Card"),
              option(Icons.settings, "Settings"),
              option(Icons.delete, "Remove Card"),
            ],
          ),
        ),
      ),
    );
  }

  // 🔧 OPTION WIDGET
  Widget option(IconData icon, String text) {
    return Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(text),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // Optional: add action later
        },
      ),
    );
  }
}