import 'package:e_commerce_app/root/models/nav_item_model.dart';
import 'package:e_commerce_app/root/widgets/custom_bottom_nav_bar.dart';
import 'package:e_commerce_app/root/widgets/tab_placeholder_view.dart';
import 'package:e_commerce_app/views/screens/home_pages/home.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  late int _currentIndex;

  // TODO: Replace placeholder views with actual feature screens once implemented.
  final List<Widget> _screens = const [
    Home(),

    TabPlaceholderView(
      title: 'Shop',
      subtitle: 'Browse curated categories and discover the latest collections.',
      icon: CupertinoIcons.bag_fill,
    ),
    TabPlaceholderView(

      title: 'My Bag',
      subtitle: 'Your selected items and checkout summary will appear here.',
      icon: CupertinoIcons.cart_fill,
    ),
    TabPlaceholderView(
      title: 'Favorites',
      subtitle: 'Save items you love to keep track of them anytime.',
      icon: CupertinoIcons.heart_fill,
    ),
    TabPlaceholderView(
      title: 'Profile',
      subtitle: 'Manage your orders, shipping addresses, and account settings.',
      icon: CupertinoIcons.person_fill,
    ),
  ];

  // TODO: Connect badgeCount on Bag tab to cart state/controller.
  List<NavItemModel> get _navItems => const [
    NavItemModel(
      label: 'Home',
      icon: CupertinoIcons.house,
      activeIcon: CupertinoIcons.house_fill,
    ),
    NavItemModel(
      label: 'Shop',
      icon: CupertinoIcons.bag,
      activeIcon: CupertinoIcons.bag_fill,
    ),
    NavItemModel(
      label: 'Bag',
      icon: CupertinoIcons.cart,
      activeIcon: CupertinoIcons.cart_fill,
      badgeCount: 2,
    ),
    NavItemModel(
      label: 'Saved',
      icon: CupertinoIcons.heart,
      activeIcon: CupertinoIcons.heart_fill,
    ),
    NavItemModel(
      label: 'Profile',
      icon: CupertinoIcons.person,
      activeIcon: CupertinoIcons.person_fill,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, _screens.length - 1);
  }

  void _onTabChanged(int index) {
    if (index == _currentIndex) return;
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        items: _navItems,
        currentIndex: _currentIndex,
        onTap: _onTabChanged,
      ),
    );
  }
}
