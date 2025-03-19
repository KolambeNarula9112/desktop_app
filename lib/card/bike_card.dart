import 'package:flutter/material.dart';
import 'package:ninja_flutter/color.dart';
import 'package:ninja_flutter/constant.dart';

class BikeInfoCard extends StatelessWidget {
  const BikeInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double screenWidth = constraints.maxWidth;
        double textSize = screenWidth * 0.05; 
        double iconSize = screenWidth * 0.03; 

        return Center(
          child: Container(
            width: screenWidth * 0.990,
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.03,
              vertical: screenWidth * 0.02,
            ),
            decoration: BoxDecoration(
              color: AppColor.bike,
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
                      width: iconSize,
                      height: iconSize,
                      decoration: BoxDecoration(
                        color: AppColor.green,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    Text(
                      "ARMED",
                      style: AppFonts.alternateGotNo3D.copyWith(
                        color: AppColor.green,
                        fontWeight: FontWeight.bold,
                        fontSize: textSize * 0.8,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenWidth * 0.02),

                Center(
                  child: Image.asset(
                    'assets/images/bike.png',
                    width: screenWidth * 0.7,
                    height: screenWidth * 0.4,
                    fit: BoxFit.contain,
                  ),
                ),
                SizedBox(height: screenWidth * 0.02),

                Stack(
                  children: [
                    Text(
                      "2024 DSR/X",
                      style: AppFonts.alternateGotNo3D.copyWith(
                        fontSize: textSize,
                        fontWeight: FontWeight.w500,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 2
                          ..color = AppColor.black,
                      ),
                    ),
                    ShaderMask(
                      shaderCallback: (Rect bounds) {
                        return LinearGradient(
                          colors: [AppColor.white, AppColor.grey],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ).createShader(bounds);
                      },
                      child: Text(
                        "2024 DSR/X",
                        style: AppFonts.alternateGotNo3D.copyWith(
                          fontSize: textSize,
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
                SizedBox(height: screenWidth * 0.01),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "DUAL SPORT",
                      style: AppFonts.alternateGotNo3D.copyWith(
                        color: Colors.white70,
                        fontSize: textSize * 0.5,
                      ),
                    ),
                    Text(
                      "VIN: 21947912014",
                      style: AppFonts.alternateGotNo3D.copyWith(
                        color: Colors.white70,
                        fontSize: textSize * 0.55,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenWidth * 0.02),
              ],
            ),
          ),
        );
      },
    );
  }
}
