import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashBoard extends StatefulWidget {
  @override
  DashBoardState createState() => DashBoardState();
}

class  DashBoardState extends State<DashBoard>{

  bool isManual = true;
  bool isPumpOn = false;
  bool isAutoMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.grass_rounded,size: 28, color: Colors.black),
              SizedBox(width: 12),
              Text(
                'Smart Irrigation',
                  style: GoogleFonts.poppins(
                  fontSize: 30, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.black),
              )
            ],
          )
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  spreadRadius: 2,
                  offset: Offset(2, 4),
                )
              ]
            ),
            child: Text(
              'Status',
                style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 15),
            ),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: SensorCard(title: 'Soil Moisture', value: '45%', icon: Icons.water_drop)),
              Expanded(child: SensorCard(title: 'Temperature', value: '28°C', icon: Icons.thermostat)),
            ],
          ),
          SizedBox(height: 12,),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: SensorCard(title: 'Humidity', value: '60%',icon: Icons.cloud)),
              Expanded(child: SensorCard(title: 'Light Intensity', value: '630 lux', icon: Icons.wb_sunny)),
              ],
            ),
            SizedBox(height: 50),
            
            Container(
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    spreadRadius: 2,
                    offset: Offset(2, 4),
                  ),
                  ],
              ),
              child: Text(
                'Pump Control',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 30),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isAutoMode ? Colors.green : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      isAutoMode = true;
                    });
                  },
                  child: Text(
                    "Auto",
                    style: GoogleFonts.poppins(fontSize: 12, 
                    fontWeight: FontWeight.normal,
                    color: Colors.white),
                  ),
                ),
                SizedBox(width: 30),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: !isAutoMode ? Colors.green : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      isAutoMode = false;
                    });
                  },
                  child: Text(
                    "Manual",
                    style: GoogleFonts.poppins(fontSize: 12, 
                    fontWeight: FontWeight.normal, 
                    color: Colors.white),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),


            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isPumpOn? Colors.green : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      isPumpOn = true;
                    });
                  },
                  child: Text(
                    "Pump ON",
                    style: GoogleFonts.poppins(fontSize: 15,
                     fontWeight: FontWeight.normal,
                      color: Colors.white),
                  ),
                ),
                SizedBox(width: 30),


                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: !isPumpOn? Colors.green : Colors.red,
                  ),
                  onPressed: () {
                    setState(() {
                      isPumpOn = false;
                    });
                  },
                  child: Text(
                    "Pump Off",
                    style: GoogleFonts.poppins(fontSize: 15,
                     fontWeight: FontWeight.normal,
                      color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        )
      ),
    );
  }
}

class SensorCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  
  SensorCard({required this.title, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Icon(icon, size: 30, color: Colors.green),
          SizedBox(height: 10),
          Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Text(value, style: TextStyle(fontSize: 18, color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}