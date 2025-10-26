import 'package:flutter/material.dart';
import 'package:portfolio/constants/colors.dart';
import 'package:portfolio/constants/size.dart';
import 'package:portfolio/widgets/contact_session.dart';
import 'package:portfolio/widgets/drawer_mobile.dart';
import 'package:portfolio/widgets/footer.dart';
import 'package:portfolio/widgets/header_desk.dart';
import 'package:portfolio/widgets/header_mobile.dart';
import 'package:portfolio/widgets/intro_desk.dart';
import 'package:portfolio/widgets/intro_mobile.dart';
import 'package:portfolio/widgets/project_section.dart';
import 'package:portfolio/widgets/skills_desk.dart';
import 'package:portfolio/widgets/skills_mobile.dart';
// ignore: avoid_web_libraries_in_flutter
import 'dart:js' as js;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final scrollController = ScrollController();
  final List<GlobalKey> navKeys = List.generate(4, (index) => GlobalKey());
  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenWidth = screenSize.width;
    return LayoutBuilder(builder: (context, constraints) {
      return Scaffold(
        key: scaffoldKey,
        backgroundColor: CustomColor.scaffoldBg,
        endDrawer: (constraints.maxWidth >= minDeskWidth)
            ? null
            : DrawerMobile(
                navItemTap: (int navIndex) {
                  scrollToSection(navIndex);
                  scaffoldKey.currentState?.closeEndDrawer();
                },
              ),
        body: SingleChildScrollView(
          controller: scrollController,
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              // Navbar
              SizedBox(
                key: navKeys.first,
              ),
              if (constraints.maxWidth >= minDeskWidth)
                HeaderDesktop(
                  navItemTap: (int navIndex) {
                    scrollToSection(navIndex);
                  },
                )
              else
                HeaderMobile(
                  onLogoTap: () {},
                  onMenuTap: () {
                    scaffoldKey.currentState?.openEndDrawer();
                  },
                ),
              //Intro
              if (constraints.maxWidth >= minDeskWidth)
                IntroDesktop()
              else
                IntroMobile(),
              // Skills
              Container(
                key: navKeys[1],
                width: screenWidth,
                padding: EdgeInsets.fromLTRB(25, 20, 25, 60),
                color: CustomColor.bgLight1,
                child: Column(
                  children: [
                    Text(
                      "What I can do",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: CustomColor.whitePrimary,
                      ),
                    ),
                    SizedBox(
                      height: 50,
                    ),
                    if (constraints.maxWidth >= medDeskWidth)
                      SkillsDesktop()
                    else
                      SkillsMobile(),
                  ],
                ),
              ),
              SizedBox(
                height: 30,
              ),
              // Projects
              ProjectSection(
                key: navKeys[2],
              ),
              SizedBox(
                height: 30,
              ),
              // Contact us
              ContactSession(
                key: navKeys[3],
              ),
              // Footer
              FooterSection(),
            ],
          ),
        ),
      );
    });
  }

  void scrollToSection(int navIndex) {
    if (navIndex == 4) {
      js.context.callMethod('open', ['']);
      return;
    }
    final key = navKeys[navIndex];
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }
}
