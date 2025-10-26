import 'package:flutter/material.dart';
import 'package:portfolio/constants/colors.dart';
import 'package:portfolio/constants/project_utils.dart';
import 'package:portfolio/widgets/project_card.dart';

class ProjectSection extends StatefulWidget {
  const ProjectSection({super.key});

  @override
  State<ProjectSection> createState() => _ProjectSectionState();
}

class _ProjectSectionState extends State<ProjectSection> {
  Set<int> hoveredIndex = {};
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    return Container(
      width: screenWidth,
      padding: EdgeInsets.fromLTRB(25, 20, 25, 60),
      child: Column(
        children: [
          Text(
            "Projects",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: CustomColor.whitePrimary,
            ),
          ),
          SizedBox(
            height: 50,
          ),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 900),
            child: Wrap(
              spacing: 25,
              runSpacing: 25,
              children: [
                for (int i = 0; i < hobbyProjectUtils.length; i++)
                  MouseRegion(
                    onEnter: (event) => onEntered(i, true),
                    onExit: (event) => onEntered(i, false),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 200),
                      transform: hoveredIndex.contains(i)
                          ? (Matrix4.identity()..translate(0, -10, 0))
                          : Matrix4.identity(),
                      child: ProjectCard(
                        project: hobbyProjectUtils[i],
                      ),
                    ),
                  ),
              ],
            ),
          ),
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
