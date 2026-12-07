import 'package:flutter/material.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../widgets/common.dart';
import 'family_dashboard_screen.dart';
import 'medicines_screen.dart';
import 'parent_home_screen.dart';
import 'profile_screen.dart';
import 'seva_screen.dart';

/// Adaptive navigation:
///  * < 840 px  (phones)            -> bottom NavigationBar
///  * 840–1199  (tablets, small web) -> NavigationRail
///  * >= 1200   (desktop, big web)   -> extended NavigationRail with labels
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final isParent = s.role == Role.parent;

    final pages = <Widget>[
      isParent
          ? const ParentHomeScreen()
          : FamilyDashboardScreen(onOpenSeva: () => setState(() => _index = 2)),
      const MedicinesScreen(),
      const SevaScreen(),
      const ProfileScreen(),
    ];

    final items = [
      (
        isParent ? Icons.home_rounded : Icons.space_dashboard_rounded,
        s.t(isParent ? 'home' : 'dashboard')
      ),
      (Icons.medication_rounded, s.t('medicines')),
      (Icons.volunteer_activism_rounded, s.t('seva')),
      (Icons.person_rounded, s.t('profile')),
    ];

    return LayoutBuilder(builder: (context, c) {
      final wide = c.maxWidth >= 840;
      final extended = c.maxWidth >= 1200;

      if (wide) {
        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                NavigationRail(
                  extended: extended,
                  minExtendedWidth: 220,
                  selectedIndex: _index,
                  onDestinationSelected: (i) => setState(() => _index = i),
                  labelType: extended
                      ? NavigationRailLabelType.none
                      : NavigationRailLabelType.all,
                  leading: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: BrandMark(compact: !extended),
                  ),
                  destinations: [
                    for (final it in items)
                      NavigationRailDestination(
                          icon: Icon(it.$1), label: Text(it.$2)),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: pages[_index]),
              ],
            ),
          ),
        );
      }

      return Scaffold(
        body: SafeArea(child: pages[_index]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: [
            for (final it in items)
              NavigationDestination(icon: Icon(it.$1), label: it.$2),
          ],
        ),
      );
    });
  }
}
