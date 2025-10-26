import 'package:flutter/material.dart';
import 'package:portfolio/constants/colors.dart';
import 'package:portfolio/constants/project_utils.dart';
import 'dart:js' as js;

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project});
  final ProjectUtils project;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 290,
      width: 260,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: CustomColor.bgLight2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: Image.asset(
              project.image,
              height: 150,
              width: 260,
              fit: BoxFit.fitWidth,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 5),
            child: Text(
              project.title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: CustomColor.whitePrimary,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: Text(
              project.subtitle,
              maxLines: 3,
              style: TextStyle(
                fontSize: 12,
                color: CustomColor.whiteSecondary,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Container(
            color: CustomColor.bgLight1,
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Text(
                  "Available on: ",
                  style:
                      TextStyle(color: CustomColor.yellowPrimary, fontSize: 10),
                ),
                Spacer(),
                if (project.iosLink != null)
                  InkWell(
                    onTap: () {
                      js.context.callMethod("open", [project.iosLink]);
                    },
                    child: Image.asset(
                      "assets/images/ios_icon.png",
                      width: 20,
                    ),
                  ),
                SizedBox(
                  width: 5,
                ),
                if (project.androidLink != null)
                  InkWell(
                    onTap: () {
                      js.context.callMethod("open", [project.androidLink]);
                    },
                    child: Image.asset(
                      "assets/images/android_icon.png",
                      width: 20,
                    ),
                  ),
                SizedBox(
                  width: 5,
                ),
                if (project.webLink != null)
                  InkWell(
                    onTap: () {
                      js.context.callMethod("open", [project.webLink]);
                    },
                    child: Image.asset(
                      "assets/images/web_icon.png",
                      width: 20,
                    ),
                  ),
                SizedBox(
                  width: 5,
                ),
                if (project.liveLink != null)
                  InkWell(
                    onTap: () {
                      js.context.callMethod("open", [project.liveLink]);
                    },
                    child: Image.asset(
                      "assets/images/live_icon.png",
                      width: 20,
                    ),
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
