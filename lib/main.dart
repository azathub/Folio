import 'dart:io';

import 'package:dynamic_color/dynamic_color.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_library/core/constants/constants.dart';
import 'package:my_library/core/constants/locale.dart';
import 'package:my_library/logic/bloc/theme_bloc/theme_bloc.dart';
import 'package:my_library/logic/bloc/welcome_bloc/welcome_bloc.dart';
import 'package:my_library/logic/cubit/selected_books_cubit.dart';
import 'package:my_library/ui/home_screen/home_screen.dart';
import 'package:my_library/ui/welcome_screen/welcome_screen.dart';
import 'package:path_provider/path_provider.dart';

late Directory appDocumentsDirectory;
late GlobalKey<ScaffoldMessengerState> snackbarKey;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  appDocumentsDirectory = await getApplicationDocumentsDirectory();
  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory((appDocumentsDirectory).path),
  );

  snackbarKey = GlobalKey<ScaffoldMessengerState>();

  final localeCodes = supportedLocales.map((e) => e.locale).toList();

  runApp(
    EasyLocalization(
      supportedLocales: localeCodes,
      path: 'assets/translations',
      fallbackLocale: const Locale('en', 'US'),
      useFallbackTranslations: true,
      child: const App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeBloc()),
        BlocProvider(create: (context) => WelcomeBloc()),
        BlocProvider(create: (context) => SelectedBooksCubit()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          if (themeState is SetThemeState) {
            return BlocBuilder<WelcomeBloc, WelcomeState>(
              builder: (context, welcomeState) {
                return FolioApp(
                  themeState: themeState,
                  welcomeState: welcomeState,
                );
              },
            );
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }
}

class FolioApp extends StatefulWidget {
  const FolioApp({
    super.key,
    required this.themeState,
    required this.welcomeState,
  });

  final SetThemeState themeState;
  final WelcomeState welcomeState;

  @override
  State<FolioApp> createState() => _FolioAppState();
}

class _FolioAppState extends State<FolioApp> with WidgetsBindingObserver {
  late bool showWelcomeScreen;

  void _decideWelcomeMode(WelcomeState welcomeState) {
    if (welcomeState is ShowWelcomeState) {
      showWelcomeScreen = true;
    } else if (welcomeState is HideWelcomeState) {
      showWelcomeScreen = false;
    } else {
      showWelcomeScreen = true;
    }
  }

  @override
  void initState() {
    super.initState();

    _decideWelcomeMode(widget.welcomeState);
  }

  @override
  Widget build(BuildContext context) {
    final localizationsDelegate = [...context.localizationDelegates];
    return DynamicColorBuilder(
      builder: (lightScheme, darkScheme) {
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
        final themeMode = widget.themeState.themeMode;

        final lightColorScheme = ColorScheme.fromSeed(
          seedColor: widget.themeState.useMaterialYou && lightScheme != null
              ? lightScheme.primary
              : widget.themeState.primaryColor,
          dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
          brightness: Brightness.light,
        );

        final lightTheme =
            ThemeData(
              colorScheme: lightColorScheme,
              brightness: Brightness.light,
              fontFamily: widget.themeState.fontFamily,
            ).copyWith(
              scaffoldBackgroundColor: lightColorScheme.surfaceContainerLowest,
              appBarTheme: AppBarTheme(
                backgroundColor: lightColorScheme.surfaceContainerLowest,
              ),
              navigationBarTheme: NavigationBarThemeData(
                backgroundColor: lightColorScheme.surfaceContainerLow,
              ),
            );

        final darkColorScheme = ColorScheme.fromSeed(
          seedColor: widget.themeState.useMaterialYou && darkScheme != null
              ? darkScheme.primary
              : widget.themeState.primaryColor,
          dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
          brightness: Brightness.dark,
          surface: widget.themeState.amoledDark ? Colors.black : null,
          surfaceContainer: widget.themeState.amoledDark ? Colors.black : null,
        );

        final darkTheme =
            ThemeData(
              colorScheme: darkColorScheme,
              brightness: Brightness.dark,
              fontFamily: widget.themeState.fontFamily,
            ).copyWith(
              scaffoldBackgroundColor: widget.themeState.amoledDark
                  ? Colors.black
                  : darkColorScheme.surfaceContainerLowest,
              appBarTheme: AppBarTheme(
                backgroundColor: widget.themeState.amoledDark
                    ? Colors.black
                    : darkColorScheme.surfaceContainerLowest,
              ),
              navigationBarTheme: NavigationBarThemeData(
                backgroundColor: widget.themeState.amoledDark
                    ? Colors.black
                    : darkColorScheme.surfaceContainerLow,
              ),
            );

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            systemNavigationBarColor: Colors.transparent,
            statusBarBrightness: themeMode == ThemeMode.system
                ? MediaQuery.platformBrightnessOf(context) == Brightness.dark
                      ? Brightness.light
                      : Brightness.dark
                : themeMode == ThemeMode.dark
                ? Brightness.light
                : Brightness.dark,
            statusBarIconBrightness: themeMode == ThemeMode.system
                ? MediaQuery.platformBrightnessOf(context) == Brightness.dark
                      ? Brightness.light
                      : Brightness.dark
                : themeMode == ThemeMode.dark
                ? Brightness.light
                : Brightness.dark,
            systemNavigationBarIconBrightness: themeMode == ThemeMode.system
                ? MediaQuery.platformBrightnessOf(context) == Brightness.dark
                      ? Brightness.light
                      : Brightness.dark
                : themeMode == ThemeMode.dark
                ? Brightness.light
                : Brightness.dark,
          ),
          child: MaterialApp(
            title: Constants.appName,
            scaffoldMessengerKey: snackbarKey,
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: themeMode,
            home: showWelcomeScreen
                ? const WelcomeScreen()
                : const HomeScreen(),
            localizationsDelegates: localizationsDelegate,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
          ),
        );
      },
    );
  }
}
