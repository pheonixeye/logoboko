import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logoboko/models/navigation_model.dart';
import 'package:provider/provider.dart';

class NavMenuItem extends StatelessWidget {
  const NavMenuItem({required this.model, super.key});
  final NavigationModel model;

  @override
  Widget build(BuildContext context) {
    return Consumer<GoRouteInformationProvider>(
      builder: (context, r, _) {
        final isSelected =
            r.value.uri.pathSegments.isNotEmpty &&
            (r.value.uri.pathSegments.last == model.path);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Padding(
            padding: EdgeInsets.only(
              left: isSelected ? 8 : 0,
            ),
            child: ListTile(
              leading: model.icon,
              title: Text(model.title),
              selected: isSelected,
              onTap: () {
                GoRouter.of(context).goNamed(model.path);
                if (Scaffold.of(context).isEndDrawerOpen) {
                  Scaffold.of(context).closeEndDrawer();
                }
              },
              selectedColor: Theme.of(
                context,
              ).listTileTheme.selectedColor?.withValues(alpha: 0.5),
              shape: isSelected
                  ? Border(
                      left: BorderSide(
                        width: 4,
                        color: Theme.of(
                          context,
                        ).colorScheme.primaryContainer,
                      ),
                    )
                  : null,
            ),
          ),
        );
      },
    );
  }
}
