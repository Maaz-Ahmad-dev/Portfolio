import 'package:flutter/material.dart';
import 'package:portfolio/constants/colors.dart';

class IntroDesktop extends StatefulWidget {
  const IntroDesktop({super.key});

  @override
  State<IntroDesktop> createState() => _IntroDesktopState();
}

class _IntroDesktopState extends State<IntroDesktop> {
  bool isImageHovered = false;
  bool isTextHovered = false;
  bool isHovered = false;
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    final screenheight = screenSize.height;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      height: screenheight / 1.2,
      constraints: BoxConstraints(minHeight: 350),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MouseRegion(
                onEnter: (event) => onTextEntered(true),
                onExit: (event) => onTextEntered(false),
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  transform: isTextHovered
                      ? (Matrix4.identity()..translate(12, 0, 0))
                      : Matrix4.identity(),
                  child: Text(
                    "Hi,\nI'm Maaz Ahmad\nAn App Developer",
                    style: TextStyle(
                      fontSize: 30,
                      height: 1.5,
                      fontWeight: FontWeight.bold,
                      color: isTextHovered
                          ? CustomColor.yellowPrimary
                          : CustomColor.whitePrimary,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 25,
              ),
              SizedBox(
                width: 250,
                child: MouseRegion(
                  onEnter: (event) => onEntered(true),
                  onExit: (event) => onEntered(false),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 200),
                    transform: isHovered
                        ? (Matrix4.identity()..translate(0, -6, 0))
                        : Matrix4.identity(),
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
            ],
          ),
          MouseRegion(
            onEnter: (event) => onImageEntered(true),
            onExit: (event) => onImageEntered(false),
            child: AnimatedContainer(
              duration: Duration(milliseconds: 200),
              transform: isImageHovered
                  ? (Matrix4.identity()..translate(0, -10, 0))
                  : Matrix4.identity(),
              child: Image.asset(
                "assets/images/my_flutter_avatar.png",
                width: screenWidth / 2,
              ),
            ),
          )
        ],
      ),
    );
  }

  void onEntered(bool isHovered) => setState(() {
        this.isHovered = isHovered;
      });

  void onTextEntered(bool isTextHovered) => setState(() {
        this.isTextHovered = isTextHovered;
      });
  void onImageEntered(bool isImageHovered) => setState(() {
        this.isImageHovered = isImageHovered;
      });
}
