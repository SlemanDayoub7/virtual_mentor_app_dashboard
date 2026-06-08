import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:virtual_mentor_app_dashboard/core/router/app_router.dart';
import 'package:virtual_mentor_app_dashboard/core/router/app_routes.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:virtual_mentor_app_dashboard/features/auth/presentation/pages/splash_page.dart';
import 'package:virtual_mentor_app_dashboard/l10n/app_localizations.dart';
import 'core/bloc/locale_bloc/locale_bloc.dart';
import 'core/bloc/session_bloc/session_bloc.dart';
import 'core/bloc/theme_bloc/theme_bloc.dart';
import 'core/di/injection_container.dart';
import 'core/theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<SessionBloc>()),
        BlocProvider.value(value: sl<ThemeBloc>()),
        BlocProvider.value(value: sl<LocaleBloc>()),
        BlocProvider(create: (_) => sl<AuthBloc>()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return BlocBuilder<LocaleBloc, LocaleState>(
            builder: (context, localeState) {
              return MaterialApp(
                title: 'Virtual Mentor',
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: themeState.themeMode,
                locale: localeState.locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                builder: (context, child) => ResponsiveBreakpoints.builder(
                  breakpoints: [
                    const Breakpoint(start: 0, end: 600, name: MOBILE),
                    const Breakpoint(start: 601, end: 1024, name: TABLET),
                    const Breakpoint(start: 1025, end: 1920, name: DESKTOP),
                    const Breakpoint(
                      start: 1921,
                      end: double.infinity,
                      name: '4K',
                    ),
                  ],
                  child: child!,
                ),
                home: const SplashPage(),
                onGenerateRoute: AppRouter.onGenerateRoute,
              );
            },
          );
        },
      ),
    );
  }
}
