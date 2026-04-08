import 'package:flutter/material.dart';

class Page1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(child: Text("M")),
                      SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Welcome back,", style: TextStyle(fontSize: 12)),
                          Text("Md Sazedul Islam Chy",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      ),
                    ],
                  ),
                  Icon(Icons.notifications_none)
                ],
              ),

              SizedBox(height: 20),

              // Balance Card
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.deepPurple, Colors.purpleAccent],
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
                    Text("Total Balance",
                        style: TextStyle(color: Colors.white70)),
                    SizedBox(height: 10),
                    Text("\$8,945.32",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text("Savings: \$5,500",
                        style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  action(Icons.send, "Transfer"),
                  action(Icons.receipt, "Bills"),
                  action(Icons.trending_up, "Invest"),
                ],
              ),

              SizedBox(height: 20),

              // Transactions
              Text("Recent Transactions",
                  style: TextStyle(fontWeight: FontWeight.bold)),

              transaction("Netflix", "-\$19.99"),
              transaction("Coffee Shop", "-\$4.50"),
              transaction("Salary", "+\$3500"),
            ],
          ),
        ),
      ),
    );
  }

  Widget action(IconData icon, String text) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(15),
          decoration:
          BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          child: Icon(icon),
        ),
        SizedBox(height: 5),
        Text(text),
      ],
    );
  }

  Widget transaction(String title, String amount) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.monetization_on),
        title: Text(title),
        trailing: Text(amount,
            style: TextStyle(
                color: amount.contains('-') ? Colors.red : Colors.green)),
      ),
    );
  }
}