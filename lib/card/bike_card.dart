
import 'package:flutter/material.dart';
import 'package:ninja_flutter/color.dart';

class BikeInfoCard extends StatelessWidget {
  const BikeInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
   
      child: Container(
        width: MediaQuery.of(context).size.width * 0.85,
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: Color(0xFF44505E),
          borderRadius: BorderRadius.circular(15), 
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min, 
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: AppColor.green,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 5),
                Text(
                  "ARMED",
                  style: TextStyle(
                    color: AppColor.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8), 
          
            Center(
              child: Image.asset(
                'assets/images/bike.png',
                width:
                    MediaQuery.of(context).size.width * 0.7, 
                height: 200,
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(height: 10),

           
            Stack(
              children: [
                Text(
                  "2024 DSR/X",
                  style: TextStyle(
                    fontSize: 20, 
                    fontWeight: FontWeight.w500,
                    foreground:
                        Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 2
                          ..color = Colors.black, 
                  ),
                ),
                ShaderMask(
                  shaderCallback: (Rect bounds) {
                    return LinearGradient(
                      colors: [Colors.white, Colors.grey],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds);
                  },
                  child: Text(
                    "2024 DSR/X",
                    style: TextStyle(
                      fontSize: 20, 
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 3.0,
                          color: Colors.black.withOpacity(0.5),
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),

  
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "DUAL SPORT",
                  style: TextStyle(color: Colors.white70, fontSize: 10),
                ),
                Text(
                  "VIN: 21947912014",
                  style: TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),

            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
