import 'package:flutter/material.dart';
import 'package:fieldbook/features/visits/domain/usecases/sync_service.dart';
import 'package:fieldbook/core/di/injection_container.dart';
import 'package:fieldbook/core/routing/app_router.dart';
import 'package:fieldbook/core/theme/app_theme.dart';
import 'package:toastification/toastification.dart';

class FieldbookApp extends StatefulWidget {
  const FieldbookApp({super.key});
  @override
  State<FieldbookApp> createState() => _FieldbookAppState();
}

class _FieldbookAppState extends State<FieldbookApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) getIt<SyncService>().synchronize();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ToastificationWrapper(
    child: MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Fieldbook',
      routerConfig: appRouter,
      theme: appTheme,
    ),
  );
}
