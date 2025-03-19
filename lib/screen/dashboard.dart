
import 'package:flutter/material.dart';
import 'package:ninja_flutter/card/battery_info.dart';
import 'package:ninja_flutter/card/bike_card.dart';
import 'package:ninja_flutter/card/fault.dart';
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
      backgroundColor: Color(0xFFF778290),
      body: Column(
        children: [
          NavBar(selectedIndex: _selectedIndex, onTap: _onNavTap),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child:
                  _selectedIndex == 0
                      ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                BikeInfoCard(),
                                SizedBox(height: 10),
                                Row(
                                  children: [
                                    BatteryInfo("12V", "BATTERY VOLTAGE"),
                                    SizedBox(width: 10),
                                    BatteryInfo("56%", "STATE OF CHARGE"),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 20),
                          Expanded(child: FaultsSection()),
                        ],
                      )
                      : Center(
                        child: Text(
                          "Coming Soon...",
                          style: TextStyle(fontSize: 24, color: Colors.black87),
                        ),
                      ),
            ),
          ),
        ],
      ),
    );
  }
}
