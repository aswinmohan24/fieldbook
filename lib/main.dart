import 'package:flutter/material.dart';
import 'package:fieldbook/core/di/injection_container.dart';
import 'package:fieldbook/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();
  runApp(const FieldbookApp());
}
