import 'package:flutter/material.dart';

class NavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const NavBar({super.key, required this.selectedIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double screenWidth = constraints.maxWidth;
        double iconSize = screenWidth * 0.06;
        double fontSize = screenWidth * 0.019;

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: screenWidth * 0.025,
          ),
          child: Row(
            children: [
              Image.asset('assets/images/iconn.png', width: iconSize),

              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    NavItem(
                      "DASHBOARD",
                      isActive: selectedIndex == 0,
                      onTap: () => onTap(0),
                      fontSize: fontSize,
                    ),
                    NavItem(
                      "FEEDBACK",
                      isActive: selectedIndex == 1,
                      onTap: () => onTap(1),
                      fontSize: fontSize,
                    ),
                    NavItem(
                      "SETTINGS",
                      isActive: selectedIndex == 2,
                      onTap: () => onTap(2),
                      fontSize: fontSize,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class NavItem extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;
  final double fontSize;

  const NavItem(
    this.title, {
    super.key,
    required this.isActive,
    required this.onTap,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? Color(0xFFFF5722) : Colors.transparent,
              width: 2.0,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: Text(
            title,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w500,
              color: isActive ? Color(0xFFFF5722) : Colors.black87,
              fontFamily: 'AlternateGotNo3D', 
            ),
          ),
        ),
      ),
    );
  }
}
