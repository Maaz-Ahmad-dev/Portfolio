import 'package:flutter/material.dart';
import 'package:portfolio/constants/colors.dart';
import 'package:portfolio/constants/nav_items.dart';
import 'package:portfolio/styles/styles.dart';
import 'package:portfolio/widgets/site_logo.dart';

class HeaderDesktop extends StatefulWidget {
  const HeaderDesktop({super.key, required this.navItemTap});
  final Function(int) navItemTap;

  @override
  State<HeaderDesktop> createState() => _HeaderDesktopState();
}

class _HeaderDesktopState extends State<HeaderDesktop> {
  Set<int> hoveredIndex = {};
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      width: double.maxFinite,
      decoration: headerDecor,
      child: Row(
        children: [
          SiteLogo(
            onTap: () {},
          ),
          Spacer(),
          for (int i = 0; i < navTitles.length; i++)
            Padding(
              padding: const EdgeInsets.only(right: 25),
              child: MouseRegion(
                onEnter: (event) => onEntered(i, true),
                onExit: (event) => onEntered(i, false),
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  transform: hoveredIndex.contains(i)
                      ? (Matrix4.identity()..translate(0, -6, 0))
                      : Matrix4.identity(),
                  child: TextButton(
                    style: ButtonStyle(
                      overlayColor: WidgetStateProperty.all(Colors.transparent),
                      backgroundColor:
                          WidgetStateProperty.all(Colors.transparent),
                      padding: WidgetStateProperty.all(EdgeInsets.zero),
                    ),
                    child: Text(
                      navTitles[i],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: hoveredIndex.contains(i)
                            ? CustomColor.yellowPrimary
                            : CustomColor.whitePrimary,
                      ),
                    ),
                    onPressed: () {
                      widget.navItemTap(i);
                    },
                  ),
                ),
              ),
            )
        ],
      ),
    );
  }

  void onEntered(int index, bool isHovered) {
    setState(() {
      if (isHovered) {
        hoveredIndex.add(index);
      } else {
        hoveredIndex.remove(index);
      }
    });
  }
}
