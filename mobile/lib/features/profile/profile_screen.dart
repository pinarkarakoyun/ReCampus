import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/session/session.dart';
import '../../core/widgets/placeholder_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.session});

  final Session session;

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'Profile',
      requirements: 'FR-05, FR-07, FR-51',
      children: [
        OutlinedButton(
          onPressed: () => context.push(AppRoutes.editProfile),
          child: const Text('Edit Profile'),
        ),
        OutlinedButton(
          onPressed: () => context.push(AppRoutes.myListings),
          child: const Text('My listings'),
        ),
        OutlinedButton(
          onPressed: () => context.push(AppRoutes.exchangeOffers),
          child: const Text('Exchange offers'),
        ),
        if (session.isAdmin)
          OutlinedButton(
            onPressed: () => context.push(AppRoutes.admin),
            child: const Text('Admin panel'),
          ),
        TextButton(
          onPressed: () {
            session.signOut();
            context.go(AppRoutes.login);
          },
          child: const Text('Log out'),
        ),
      ],
    );
  }
}
