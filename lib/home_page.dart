import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dashboard.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        elevation: 8,
        shadowColor: Colors.black.withOpacity(0.7),
        title: Text(
              'Smart Irrigation',
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 30),
              ),
          centerTitle: true,
       ),
      body: Stack(
        children: [
          Opacity(
            opacity: 0.3,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/beautiful-greenery.jpg"),
                  fit: BoxFit.cover,
                  alignment: Alignment(-0.4, 0),
                  ),
              ),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.5),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 100),
               child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.grass_rounded, size: 150, color: Colors.green),
                  SizedBox(height: 20),
                  Text(
                    "Welcome to Smart Irrigation and Monitoring",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  SizedBox(height: 40),
                  Text(
                    "Monitor and Control your Farm \n Without taking a Sweat",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.normal),
                  ),
                  SizedBox(height: 40),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    ),
                    onPressed: () {
                       Navigator.push(
                      context,
                  MaterialPageRoute(builder: (context) => DashBoard()),
                );
              },
              child: Text("Enter Dashboard", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black)),
            ), 
          ],
        ),
      ),
        ],
      ),
    );
  }
}