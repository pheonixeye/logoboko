import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logoboko/utils/app_assets.dart';
import 'package:logoboko/widgets/side_nav_menu/side_nav_menu.dart';

class AppSkeleton extends StatelessWidget {
  const AppSkeleton({required this.navigationShell, super.key});
  final StatefulNavigationShell navigationShell;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        automaticallyImplyActions: false,
        title: Row(
          spacing: 4,
          children: [
            Image.asset(
              AppAssets.logo,
              width: 50,
              height: 50,
            ),
            const Text(
              'LogoBoko',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          Builder(
            builder: (context) {
              return IconButton(
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                },
                icon: const Icon(
                  Icons.menu,
                ),
              );
            },
          ),
        ],
      ),
      endDrawer: const SideNavMenu(),
      body: navigationShell,
    );
  }
}
