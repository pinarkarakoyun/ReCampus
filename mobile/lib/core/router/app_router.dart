import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/admin/admin_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/register_screen.dart';
import '../../features/auth/verify_email_screen.dart';
import '../../features/exchange/exchange_offers_screen.dart';
import '../../features/exchange/offer_exchange_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/listings/listing_detail_screen.dart';
import '../../features/listings/listing_filters.dart';
import '../../features/listings/listing_form_screen.dart';
import '../../features/listings/listing_repository.dart';
import '../../features/listings/my_listings_screen.dart';
import '../../features/messages/chat_screen.dart';
import '../../features/messages/messages_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/profile/edit_profile_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/search/filters_screen.dart';
import '../../features/search/photo_search_screen.dart';
import '../../features/search/search_screen.dart';
import '../session/session.dart';
import '../widgets/main_shell.dart';
import 'app_routes.dart';
import 'auth_redirect.dart';

GoRouter createRouter(Session session, ListingRepository listings) {
  final rootKey = GlobalKey<NavigatorState>();

  return GoRouter(
    navigatorKey: rootKey,
    initialLocation: AppRoutes.login,
    // Giriş/çıkış yapılınca authRedirect yeniden çalışır.
    refreshListenable: session,
    redirect: (context, state) => authRedirect(
      isLoggedIn: session.isLoggedIn,
      isAdmin: session.isAdmin,
      location: state.matchedLocation,
    ),
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (_, _) => LoginScreen(session: session),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (_, _) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.verifyEmail,
        builder: (_, _) => VerifyEmailScreen(session: session),
      ),

      // Alt menülü ekranlar. Her sekme kendi geçmişini korur.
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => MainShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (_, _) => HomeScreen(repository: listings),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.search,
                builder: (_, _) => SearchScreen(repository: listings),
                routes: [
                  GoRoute(
                    path: 'photo',
                    builder: (_, _) => const PhotoSearchScreen(),
                  ),
                  GoRoute(
                    path: 'filters',
                    parentNavigatorKey: rootKey,
                    builder: (_, state) => FiltersScreen(
                      repository: listings,
                      initial:
                          state.extra as ListingFilters? ??
                          const ListingFilters(),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.messages,
                builder: (_, _) => const MessagesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.profile,
                builder: (_, _) => ProfileScreen(session: session),
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (_, _) => const EditProfileScreen(),
                  ),
                  GoRoute(
                    path: 'listings',
                    builder: (_, _) => const MyListingsScreen(),
                  ),
                  GoRoute(
                    path: 'offers',
                    builder: (_, _) => const ExchangeOffersScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      // Tam ekran açılanlar
      GoRoute(
        path: AppRoutes.notifications,
        builder: (_, _) => const NotificationsScreen(),
      ),
      GoRoute(path: AppRoutes.admin, builder: (_, _) => const AdminScreen()),
      // '/listings/:id'den önce gelmeli; yoksa 'new' bir id sanılır.
      GoRoute(
        path: AppRoutes.createListing,
        builder: (_, _) => ListingFormScreen(repository: listings),
      ),
      GoRoute(
        path: '/listings/:id',
        builder: (_, state) => ListingDetailScreen(
          listingId: state.pathParameters['id']!,
          repository: listings,
        ),
        routes: [
          GoRoute(
            path: 'edit',
            builder: (_, state) => ListingFormScreen(
              listingId: state.pathParameters['id'],
              repository: listings,
            ),
          ),
          GoRoute(
            path: 'offer',
            builder: (_, state) =>
                OfferExchangeScreen(listingId: state.pathParameters['id']!),
          ),
        ],
      ),
      GoRoute(
        path: '/chats/:id',
        builder: (_, state) => ChatScreen(chatId: state.pathParameters['id']!),
      ),
    ],
  );
}
