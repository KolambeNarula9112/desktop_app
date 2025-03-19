import 'package:flutter/material.dart';
import 'package:ninja_flutter/card/battery_info.dart';
import 'package:ninja_flutter/card/bike_card.dart';
import 'package:ninja_flutter/card/fault.dart';
import 'package:ninja_flutter/color.dart';
import 'package:ninja_flutter/constant.dart';
import 'package:ninja_flutter/widget/nav.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  void _onNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: Column(
        children: [
          NavBar(selectedIndex: _selectedIndex, onTap: _onNavTap),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: _selectedIndex == 0
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Flexible(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(width: 400, child: BikeInfoCard()),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  Flexible(
                                    child: BatteryInfo(
                                      "12V",
                                      "BATTERY VOLTAGE",
                                      fontStyle: AppFonts.alternateGotNo3D, 
                                    ),
                                  ),
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width * 0.02,
                                  ),
                                  Flexible(
                                    child: BatteryInfo(
                                      "56%",
                                      "STATE OF CHARGE",
                                      fontStyle: AppFonts.alternateGotNo3D,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 40),
                        Expanded(child: FaultsSection()),
                      ],
                    )
                  :  Center(
                      child: Text(
                        "Coming Soon...",
                        style: AppFonts.alternateGotNo3D, 
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
