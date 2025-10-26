import 'package:flutter/material.dart';
import 'package:portfolio/constants/colors.dart';
import 'package:portfolio/constants/size.dart';
import 'package:portfolio/constants/social.dart';
import 'package:portfolio/widgets/custom_textfield.dart';
import 'dart:js' as js;

class ContactSession extends StatefulWidget {
  const ContactSession({super.key});

  @override
  State<ContactSession> createState() => _ContactSessionState();
}

class _ContactSessionState extends State<ContactSession> {
  bool isHovered = false;
  Set<int> hoveredIndex = {};
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(25, 20, 25, 60),
      color: CustomColor.bgLight1,
      child: Column(
        children: [
          Text(
            "Get in touch",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: CustomColor.whitePrimary,
            ),
          ),
          SizedBox(
            height: 50,
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= minDeskWidth) {
                return getDesktopVer();
              } else {
                return getMobileVer();
              }
            },
          ),
          SizedBox(
            height: 15,
          ),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 700,
            ),
            child: CustomTextfield(
              hintText: "Type your message",
              maxLines: 8,
            ),
          ),
          SizedBox(
            height: 20,
          ),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 700,
            ),
            child: SizedBox(
              width: double.maxFinite,
              child: MouseRegion(
                onEnter: (event) => onEntered(true),
                onExit: (event) => onEntered(false),
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: CustomColor.yellowPrimary),
                    onPressed: () {},
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        "Get in Touch",
                        style: TextStyle(
                            color: isHovered ? Colors.black87 : Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 30,
          ),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 300),
            child: Divider(
              thickness: 2,
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              for (int i = 0; i <= 3; i++)
                MouseRegion(
                  onEnter: (event) => onSnsEntered(i, true),
                  onExit: (event) => onSnsEntered(i, false),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 200),
                    transform: hoveredIndex.contains(i)
                        ? (Matrix4.identity()..translate(0, -5, 0))
                        : Matrix4.identity(),
                    child: InkWell(
                      onTap: () {
                        js.context.callMethod('open', [snsLinks[i]]);
                      },
                      child: Image.asset(
                        snsImgs[i],
                        width: 28,
                        color: hoveredIndex.contains(i)
                            ? CustomColor.yellowPrimary
                            : CustomColor.whitePrimary,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget getDesktopVer() {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 700),
      child: Row(
        children: [
          Flexible(
            child: CustomTextfield(
              hintText: "Name",
            ),
          ),
          SizedBox(
            width: 15,
          ),
          Flexible(
            child: CustomTextfield(
              hintText: "Email",
            ),
          ),
        ],
      ),
    );
  }

  Column getMobileVer() {
    return Column(
      children: [
        CustomTextfield(
          hintText: "Name",
        ),
        SizedBox(
          height: 15,
        ),
        CustomTextfield(
          hintText: "Email",
        ),
      ],
    );
  }

  void onEntered(bool isHovered) {
    setState(() {
      this.isHovered = isHovered;
    });
  }

  void onSnsEntered(int index, bool isHovered) {
    setState(() {
      if (isHovered) {
        hoveredIndex.add(index);
      } else {
        hoveredIndex.remove(index);
      }
    });
  }
}
