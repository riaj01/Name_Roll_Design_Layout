import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SecondaryNumbersPage(),
    );
  }
}

class SecondaryNumbersPage extends StatelessWidget {
  const SecondaryNumbersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0D1F1E),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Secondary Numbers"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            numberCard(
              number: "+1 (555) 987-6543",
              label: "Home • Added 2mo ago",
            ),
            SizedBox(height: 20),
            numberCard(
              number: "+44 20 7123 4567",
              label: "Work • Unverified",
            ),
          ],
        ),
      ),
    );
  }

  Widget numberCard({required String number, required String label}) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF102B2A),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.white24,
            blurRadius: 6,
            spreadRadius: 1,
          )
        ],
      ),
      child: Row(
        children: [
          // Left Icon
          Container(
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white10,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.phone, color: Colors.white),
          ),

          SizedBox(width: 16),

          // Text Section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  number,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // Right Icons
          Row(
            children: [
              Icon(Icons.edit, color: Colors.white70),
              SizedBox(width: 12),
              Icon(Icons.delete, color: Colors.white70),
            ],
          )
        ],
      ),
    );
  }
}
