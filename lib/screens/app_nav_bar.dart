import 'package:flutter/material.dart';
import 'package:legal_shield/notifications/cloud_messaging_service.dart';
import 'package:legal_shield/providers/app_provider.dart';
import 'package:legal_shield/providers/user_provider.dart';
import 'package:legal_shield/screens/messages_screen.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

import 'home_screen.dart';

final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

class AppNavBar extends StatefulWidget {
  const AppNavBar({
    super.key,
  });

  @override
  State<AppNavBar> createState() => _AppNavBarState();
}

class _AppNavBarState extends State<AppNavBar> {
  late AppProvider _appProvider;
  late UserProvider _userProvider;
  final cloudMessagingService = CloudMessagingService();
  int _selectedIndex = 0;
  late PageController _pageController;

  final screens = <Widget>[
    const HomeScreen(),
    const MessagesScreen(),
    const HomeScreen(),
    const HomeScreen(),
  ];

  void _changeIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.jumpToPage(index);
  }

  @override
  void initState() {
    super.initState();
    _appProvider = context.appProvider;
    _userProvider = context.userProvider;
    _pageController = PageController(initialPage: 0);
    cloudMessagingService.requestPermission();
    _userProvider.updateDeviceToken(context);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedIconColor = context.colorScheme.inverseSurface;
    return Scaffold(
      key: _scaffoldKey,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        indicatorColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        onDestinationSelected: (index) {
          if (index == 0) {
            _changeIndex(index);
          } else {
            _userProvider.handleGuest(
              context,
              action: () {
                _changeIndex(index);
              },
            );
          }
        },
        destinations: <Widget>[
          NavigationDestination(
            selectedIcon: const CustomSvg(MyIcons.homeFilled),
            icon: const CustomSvg(MyIcons.home),
            label: "",
          ),
          NavigationDestination(
            selectedIcon: const CustomSvg(MyIcons.chatFilled),
            icon: const CustomSvg(MyIcons.chat),
            label: "",
          ),
          NavigationDestination(
            selectedIcon: const CustomSvg(MyIcons.shieldMixed),
            icon: const CustomSvg(MyIcons.shieldMixed),
            label: "",
          ),
          NavigationDestination(
            selectedIcon: const CustomSvg(MyIcons.verify),
            icon: const CustomSvg(MyIcons.verify),
            label: "",
          ),
        ],
      ),
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: screens.map((element) {
          return element;
        }).toList(),
      ),
    );
  }
}
