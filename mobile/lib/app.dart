import 'package:flutter/material.dart';

import 'core/router/app_router.dart';
import 'core/session/session.dart';
import 'core/theme/app_theme.dart';
import 'features/listings/fake_listing_repository.dart';

class RecampusApp extends StatefulWidget {
  const RecampusApp({super.key});

  @override
  State<RecampusApp> createState() => _RecampusAppState();
}

class _RecampusAppState extends State<RecampusApp> {
  // Router burada bir kez oluşturulur; build içinde oluşturulsaydı
  // her yeniden çizimde navigasyon geçmişi sıfırlanırdı.
  final _session = Session();
  late final _router = createRouter(_session, FakeListingRepository());

  @override
  void dispose() {
    _router.dispose();
    _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'RECAMPUS',
      theme: AppTheme.light,
      routerConfig: _router,
    );
  }
}
