import 'package:flutter/material.dart';
import 'package:portfolio/constants/colors.dart';
import 'package:portfolio/constants/skills.dart';

class SkillsDesktop extends StatefulWidget {
  const SkillsDesktop({super.key});

  @override
  State<SkillsDesktop> createState() => _SkillsDesktopState();
}

class _SkillsDesktopState extends State<SkillsDesktop> {
  Set<int> hoveredIndex = {};
  Set<int> tileHoveredIndex = {};
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 450,
          ),
          child: Wrap(
            spacing: 5,
            runSpacing: 5,
            children: [
              for (int i = 0; i < platformItems.length; i++)
                MouseRegion(
                  onEnter: (event) => onTileEntered(i, true),
                  onExit: (event) => onTileEntered(i, false),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 200),
                    child: Container(
                      width: 200,
                      decoration: BoxDecoration(
                        color: CustomColor.bgLight2,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: ListTile(
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        leading: Image.asset(
                          platformItems[i]["img"],
                          width: 26,
                          color: tileHoveredIndex.contains(i)
                              ? CustomColor.yellowPrimary
                              : CustomColor.whitePrimary,
                        ),
                        title: Text(
                          platformItems[i]["title"],
                          style: TextStyle(
                            color: tileHoveredIndex.contains(i)
                                ? CustomColor.yellowPrimary
                                : CustomColor.whitePrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                )
            ],
          ),
        ),
        SizedBox(
          width: 20,
        ),
        Flexible(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 500,
            ),
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (int i = 0; i < skillItems.length; i++)
                  MouseRegion(
                    onEnter: (event) => onEntered(i, true),
                    onExit: (event) => onEntered(i, false),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 200),
                      transform: hoveredIndex.contains(i)
                          ? (Matrix4.identity()..translate(5, 0, 0))
                          : Matrix4.identity(),
                      child: Chip(
                        backgroundColor: CustomColor.bgLight2,
                        label: Text(
                          skillItems[i]["title"],
                        ),
                        avatar: Image.asset(skillItems[i]["img"]),
                      ),
                    ),
                  )
              ],
            ),
          ),
        )
      ],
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

  void onTileEntered(int index, bool isHovered) {
    setState(() {
      if (isHovered) {
        tileHoveredIndex.add(index);
      } else {
        tileHoveredIndex.remove(index);
      }
    });
  }
}
