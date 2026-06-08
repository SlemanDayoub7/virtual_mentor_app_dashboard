import 'package:flutter/material.dart';

import 'package:flutter/services.dart';
import 'app.dart';
import 'core/bloc/locale_bloc/locale_bloc.dart';
import 'core/bloc/theme_bloc/theme_bloc.dart';
import 'core/di/injection_container.dart';
import 'core/storage/shared_prefs_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );

  await SharedPrefsHelper.init();
  await setupInjection();

  sl<ThemeBloc>().add(ThemeLoaded());
  sl<LocaleBloc>().add(LocaleLoaded());

  runApp(const App());
}
