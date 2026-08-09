import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logoboko/providers/px_auth.dart';
import 'package:logoboko/providers/px_theme.dart';
import 'package:logoboko/router/pages.dart';
import 'package:logoboko/router/router.dart';
import 'package:logoboko/widgets/side_nav_menu/nav_menu_item.dart';
import 'package:provider/provider.dart';

const doctorMale =
    'https://res.cloudinary.com/dw5zbj6pk/image/upload/v1785872801/doctor_male_o8py7q.png';
const doctorFemale =
    'https://res.cloudinary.com/dw5zbj6pk/image/upload/v1785872801/doctor_female_lpd1g2.png';

String get _getImageUrl {
  final rand = Random.secure();
  final bool = rand.nextBool();
  return bool ? doctorMale : doctorFemale;
}

class SideNavMenu extends StatelessWidget {
  const SideNavMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final routerState = GoRouterState.of(context);
    return Drawer(
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () {
                  Scaffold.of(context).closeEndDrawer();
                },
                icon: const Icon(Icons.close),
              ),
              const Spacer(),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Card(
                    child: Image.network(_getImageUrl),
                  ),
                  title: const Text(
                    'Dr. A. Smith',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text(
                    'Neurosurgery',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {
                    GoRouter.of(context).goNamed(AppRouter.profile);
                    if (Scaffold.of(context).isEndDrawerOpen) {
                      Scaffold.of(context).closeEndDrawer();
                    }
                  },
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          ListTile(
            title: Text(
              'Clinical Modules',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          ...pages.map((model) {
            return NavMenuItem(
              model: model,
              matchedLocation: routerState.matchedLocation,
            );
          }),
          const SizedBox(
            height: 10,
          ),
          ListTile(
            title: Text(
              'System Setup',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ListTile(
              leading: const Icon(Icons.theater_comedy),
              title: const Text('App Theme'),
              onTap: () {
                context.read<PxTheme>().toggleTheme();
                if (Scaffold.of(context).isEndDrawerOpen) {
                  Scaffold.of(context).closeEndDrawer();
                }
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Log Out'),
              onTap: () async {
                final auth = context.read<PxAuth>();
                await auth.logout();
              },
            ),
          ),
        ],
      ),
    );
  }
}
