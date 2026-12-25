import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../router/app_routes.dart';
import '../theme/app_theme.dart';

/// Alt menülü ekranların çerçevesi: 4 sekme ve ortada "+" butonu.
///
/// "+" bir sekme değildir; ilan formunu tam ekran açar (Şekil 5.2).
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  void _openTab(int index) {
    // Açık olan sekmeye tekrar basılırsa sekmenin ilk ekranına dönülür.
    shell.goBranch(index, initialLocation: index == shell.currentIndex);
  }

  Widget _tab(int index, IconData icon, IconData activeIcon, String label) {
    final selected = index == shell.currentIndex;
    final color = selected ? AppColors.primary : AppColors.textMuted;
    return Expanded(
      child: Semantics(
        selected: selected,
        button: true,
        child: InkWell(
          onTap: () => _openTab(index),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(selected ? activeIcon : icon, color: color),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w600 : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: shell,
      bottomNavigationBar: Material(
        color: Colors.white,
        shape: const Border(top: BorderSide(color: AppColors.border)),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _tab(0, Icons.home_outlined, Icons.home, 'Home'),
                _tab(1, Icons.search, Icons.search, 'Search'),
                Expanded(
                  child: Center(
                    child: IconButton.filled(
                      tooltip: 'Create listing',
                      iconSize: 28,
                      constraints: const BoxConstraints.tightFor(
                        width: 52,
                        height: 52,
                      ),
                      onPressed: () => context.push(AppRoutes.createListing),
                      icon: const Icon(Icons.add),
                    ),
                  ),
                ),
                _tab(
                  2,
                  Icons.chat_bubble_outline,
                  Icons.chat_bubble,
                  'Messages',
                ),
                _tab(3, Icons.person_outline, Icons.person, 'Profile'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
