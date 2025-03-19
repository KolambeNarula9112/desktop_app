import 'package:flutter/material.dart';
import 'package:ninja_flutter/constant.dart';

class BatteryInfo extends StatelessWidget {
  final String value;
  final String label;

  const BatteryInfo(this.value, this.label, {super.key, required TextStyle fontStyle});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double textSize = constraints.maxWidth * 0.15;
        return Container(
          padding: EdgeInsets.all(constraints.maxWidth * 0.05),
          decoration: BoxDecoration(
            color: Color(0xFFB5C1CF),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (value.contains("%"))
                    Icon(Icons.bolt, color: Colors.green, size: textSize * 0.8),
                  Text(
                    value,
                    style: AppFonts.alternateGotNo3D.copyWith(
                      fontSize: textSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              SizedBox(height: textSize * 0.1),
              Text(
                label,
                textAlign: TextAlign.center,
                style: AppFonts.alternateGotNo3D.copyWith(
                  fontSize: textSize * 0.4,
                  color: Colors.black54,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
