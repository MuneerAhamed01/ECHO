import 'package:echo_app/app/echo_app.dart';
import 'package:echo_app/bootstrap/app_bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final overrides = await AppBootstrap.createOverrides();

  runApp(
    ProviderScope(
      overrides: overrides,
      child: const EchoApp(),
    ),
  );
}
