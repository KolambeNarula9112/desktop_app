import 'package:flutter/material.dart';
import 'package:ninja_flutter/color.dart';
import 'package:ninja_flutter/constant.dart';

class FaultsSection extends StatelessWidget {
  const FaultsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double screenWidth = constraints.maxWidth;
        double textSize = screenWidth * 0.05; 
        double iconSize = screenWidth * 0.04; 

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.03,
                vertical: screenWidth * 0.02,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColor.white, AppColor.linear],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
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
                      Text(
                        "FAULTS",
                        style: AppFonts.alternateGotNo3D.copyWith(
                          fontSize: textSize * 0.9,
                          fontWeight: FontWeight.bold,
                          color: AppColor.black,
                        ),
                      ),
                      SizedBox(width: screenWidth * 0.02),
                      CircleAvatar(
                        radius: iconSize * 0.5,
                        backgroundColor: Color(0xFF5D6D80),
                        child: Text(
                          "1",
                          style: AppFonts.alternateGotNo3D.copyWith(
                            fontSize: textSize * 0.35,
                            fontWeight: FontWeight.bold,
                            color: AppColor.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: screenWidth * 0.015),

                  Center(
                    child: Image.asset(
                      "assets/images/symbol.png",
                      width: screenWidth * 0.19,
                      height: screenWidth * 0.15,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: screenWidth * 0.05),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: iconSize * 0.7,
                        backgroundColor: AppColor.red,
                        child: Text(
                          "01",
                          style: AppFonts.alternateGotNo3D.copyWith(
                            fontSize: textSize * 0.5,
                            fontWeight: FontWeight.w600,
                            color: AppColor.white,
                          ),
                        ),
                      ),
                      SizedBox(width: screenWidth * 0.025),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "High Throttle",
                              style: AppFonts.nimbusSanNovTMedRegular.copyWith(
                                fontSize: textSize * 0.65,
                                fontWeight: FontWeight.w500,
                                color: AppColor.bike,
                              ),
                            ),
                            SizedBox(height: screenWidth * 0.005),
                            Padding(
                              padding: EdgeInsets.only(right: screenWidth * 0.02),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      "Likely throttle connection or \n potentiometer issue",
                                      style: AppFonts.nimbusSanNovTMedRegular.copyWith(
                                        
                                        fontSize: textSize * 0.45,
                                        color: AppColor.bike,
                                         fontWeight: FontWeight.w400,
                                        height: 1.2,
                                      ),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {},
                                    style: TextButton.styleFrom(
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      padding: EdgeInsets.symmetric(
                                        horizontal: screenWidth * 0.03,
                                        vertical: screenWidth * 0.01,
                                      ),
                                    ),
                                    child: Text(
                                      "Troubleshoot",
                                      style: AppFonts.alternateGotNo3D.copyWith(
                                        color: AppColor.red,
                                        fontSize: textSize * 0.45,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    color: AppColor.bike.withOpacity(0.2),
                    thickness: 1,
                    height: screenWidth * 0.06,
                    indent: screenWidth * 0.08,
                    endIndent: screenWidth * 0.03,
                  ),
                  SizedBox(height: screenWidth * 0.15),
                ],
              ),
            ),

            SizedBox(height: screenWidth * 0.08),
            Align(
              alignment: Alignment.bottomRight,
              child: ElevatedButton.icon(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.09,
                    vertical: screenWidth * 0.07,
                  ),
                  minimumSize: Size(screenWidth * 0.5, screenWidth * 0.12),
                ),
                icon: Icon(
                  Icons.double_arrow,
                  color: AppColor.white,
                  size: textSize * 0.9,
                ),
                label: Text(
                  "Start Repair",
                  style: AppFonts.alternateGotNo3D.copyWith(
                    color: AppColor.white,
                    fontSize: textSize * 0.8,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
