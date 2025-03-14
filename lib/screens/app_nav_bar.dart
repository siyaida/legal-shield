import 'package:flutter/material.dart';
import 'package:legal_shield/network/my_collections.dart';
import 'package:legal_shield/notifications/cloud_messaging_service.dart';
import 'package:legal_shield/providers/app_provider.dart';
import 'package:legal_shield/providers/user_provider.dart';
import 'package:legal_shield/screens/chatbot_screen.dart';
import 'package:legal_shield/screens/faq_screen.dart';
import 'package:legal_shield/screens/profile_screen.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

import '../widgets/ai_home_button.dart';
import 'home/home_screen.dart';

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
    const ChatbotScreen(
      hideNotification: false,
    ),
    const FaqScreen(
      collection: MyCollections.faqs,
    ),
    const ProfileScreen(),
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
    cloudMessagingService.init(context);
    _userProvider.updateDeviceToken(context);
    _userProvider.toggleSubscription();
  }

  void _onSelect(index) {
    if (index == 1) {
      _userProvider.handleGuest(
        context,
        action: () {
          _changeIndex(index);
        },
      );
    } else {
      _changeIndex(index);
    }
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
        backgroundColor: Colors.transparent,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        onDestinationSelected: _onSelect,
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: CustomSvg(MyIcons.homeFilled),
            icon: CustomSvg(MyIcons.home),
            label: "",
          ),
          NavigationDestination(
            selectedIcon: CustomSvg(MyIcons.chatFilled),
            icon: CustomSvg(MyIcons.chat),
            label: "",
          ),
          NavigationDestination(
            selectedIcon: CustomSvg(MyIcons.faqsFilled),
            icon: CustomSvg(MyIcons.faqs),
            label: "",
          ),
          NavigationDestination(
            selectedIcon: CustomSvg(MyIcons.profileFilled),
            icon: CustomSvg(MyIcons.profile),
            label: "",
          ),
        ],
      ),
      body: Scaffold(
        bottomNavigationBar: _selectedIndex != 1
            ? BottomAppBar(
                height: 60,
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: kScreenMargin),
                child: AiHomeButton(
                  onPressed: () {
                    _onSelect(1);
                  },
                ),
              )
            : null,
        body: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: screens.map((element) {
            return element;
          }).toList(),
        ),
      ),
    );
  }
}
