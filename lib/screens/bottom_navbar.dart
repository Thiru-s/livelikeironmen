import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:live_like_iron_man_flutter/screens/devotional/bottomcalenderview.dart';
import 'package:live_like_iron_man_flutter/screens/devotional/devotional.dart';
import 'package:live_like_iron_man_flutter/screens/latest_news/latest_news_screen.dart';
import 'package:live_like_iron_man_flutter/screens/prayer_request/prayer_request.dart';
import 'package:live_like_iron_man_flutter/screens/resources/documents/resource.dart';
import 'package:live_like_iron_man_flutter/utils/color.dart';
import 'package:live_like_iron_man_flutter/utils/custom_widgets.dart';
import 'package:live_like_iron_man_flutter/utils/shared_preference.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:url_launcher/url_launcher.dart';

class BottomNavBar extends StatefulWidget {
  final int initialIndex;

  const BottomNavBar({super.key, required this.initialIndex});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  late PersistentTabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: widget.initialIndex);
  }

  List<PersistentTabConfig> _tabs() => [
    PersistentTabConfig(
      screen: const Devotional(sharedPostDateTimestamp: "",),
      item: ItemConfig(
        icon: customImageAsset(
            imagePath: "assets/images/devotional1.png",
            height: 29,
            width: 29),
        inactiveIcon: customImageAsset(
            imagePath: "assets/images/devotional1.png",
            height: 29,
            width: 29,
            color: Colors.grey),
        title: "Devotional",
        activeForegroundColor: AppColors.whiteColor,
        inactiveForegroundColor: Colors.grey,
        textStyle: GoogleFonts.roboto(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    ),
    PersistentTabConfig(
      screen: Resource(),
      item: ItemConfig(
        icon: customImageAsset(
            imagePath: "assets/images/resource1.png",
            height: 29,
            width: 29),
        inactiveIcon: customImageAsset(
            imagePath: "assets/images/resource1.png",
            height: 29,
            width: 29,
            color: Colors.grey),
        title: "Resource",
        activeForegroundColor: AppColors.whiteColor,
        inactiveForegroundColor: Colors.grey,
        textStyle: GoogleFonts.roboto(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    ),
    PersistentTabConfig(
      screen: PrayerRequest(tabController: _controller),
      item: ItemConfig(
        icon: SvgPicture.asset(
          'assets/images/pray.svg',
          width: 29,
          height: 29,
          color: AppColors.whiteColor,
        ),
        inactiveIcon: SvgPicture.asset(
          'assets/images/pray.svg',
          width: 29,
          height: 29,
          color: Colors.grey,
        ),
        title: "Prayer",
        activeForegroundColor: AppColors.whiteColor,
        inactiveForegroundColor: Colors.grey,
        textStyle: GoogleFonts.roboto(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    ),
    PersistentTabConfig(
      screen: LatestNewsScreen(
        title: "Latest News",
        tabController: _controller,
      ),
      item: ItemConfig(
        icon: InkWell(
          child: customImageAsset(
              imagePath: "assets/images/TV_1.png",
              height: 29,
              width: 29,
              color: Colors.white),
        ),
        inactiveIcon: customImageAsset(
            imagePath: "assets/images/TV_1.png",
            height: 29,
            width: 29,
            color: Colors.grey),
        title: "LLIM",
        activeForegroundColor: AppColors.whiteColor,
        inactiveForegroundColor: Colors.grey,
        textStyle: GoogleFonts.roboto(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) => PersistentTabView(
    navBarHeight: 60,
    backgroundColor: const Color(0xff000000),
    controller: _controller,
    tabs: _tabs(),
    onTabChanged: (index) {
 /*     setState(() {
        // Pause all video controllers when the tab changes
        if (index != 3) { // Assuming LatestNewsScreen is at index 3
          if (_controller != null) {
            _controller.index = 3;
          }
        }
      });*/
    },
    navBarBuilder: (navBarConfig) => Style1BottomNavBar(
      navBarConfig: navBarConfig,
      navBarDecoration: const NavBarDecoration(
        color: Color(0xff000000),
        padding: EdgeInsets.all(6),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(15),
          topLeft: Radius.circular(15),
        ),
      ),
    ),
  );

  Future<void> _launchInAppWithBrowserOptions(Uri url) async {
    if (!await launchUrl(
      url,
      mode: LaunchMode.inAppBrowserView,
      browserConfiguration: const BrowserConfiguration(/*showTitle: true*/),
    )) {
      throw Exception('Could not launch $url');
    }
  }
}
