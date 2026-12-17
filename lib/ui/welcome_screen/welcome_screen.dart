import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_library/core/themes/app_theme.dart';
import 'package:my_library/generated/locale_keys.g.dart';
import 'package:my_library/logic/bloc/theme_bloc/theme_bloc.dart';
import 'package:my_library/logic/bloc/welcome_bloc/welcome_bloc.dart';
import 'package:my_library/ui/home_screen/home_screen.dart';
import 'package:my_library/ui/welcome_screen/widgets/widgets.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final _controller = PageController();

  void _moveToBookScreen() {
    BlocProvider.of<WelcomeBloc>(context)
        .add(const ChangeWelcomeEvent(showWelcome: false));

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        if (state is SetThemeState) {
          AppTheme.init(state, context);
          return Scaffold(
            appBar: AppBar(automaticallyImplyLeading: false),
            body: SafeArea(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                          child: Text(
                            LocaleKeys.welcome_1.tr(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Expanded(
                    child: PageView(
                      controller: _controller,
                      children: [
                        WelcomePageText(
                          descriptions: [
                            LocaleKeys.welcome_1_description_1.tr(),
                            LocaleKeys.welcome_1_description_2.tr(),
                          ],
                          image: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Theme.of(context)
                                  .colorScheme
                                  .primaryContainer
                                  .withAlpha(15),
                            ),
                            child: Image.asset(
                              'assets/icons/folio-app-icon-transparent.png',
                              width: MediaQuery.of(context).size.width * 0.25,
                              height: MediaQuery.of(context).size.width * 0.25,
                            ),
                          ),
                        ),
                        WelcomePageText(
                          descriptions: [
                            LocaleKeys.welcome_2_description_1.tr(),
                            LocaleKeys.welcome_2_description_2.tr(),
                          ],
                          image: Icon(
                            Icons.highlight_alt_rounded,
                            size: 60,
                            color: Theme.of(context)
                                .colorScheme
                                .primaryContainer,
                          ),
                        ),
                        WelcomePageText(
                          descriptions: [
                            LocaleKeys.welcome_3_description_1.tr(),
                            LocaleKeys.welcome_3_description_2.tr(),
                            LocaleKeys.welcome_3_description_3.tr(),
                          ],
                          image: Icon(
                            Icons.bookmark_added_rounded,
                            size: 60,
                            color: Theme.of(context)
                                .colorScheme
                                .primaryContainer,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Image.asset('assets/images/welcome.png'),
                              Spacer(),
                              WelcomeOpenAppButton(
                                description: LocaleKeys.start_button.tr(),
                                onPressed: _moveToBookScreen,
                              ),
                              const SizedBox(height: 40),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SmoothPageIndicator(
                    controller: _controller,
                    count: 4,
                    effect: ExpandingDotsEffect(
                      activeDotColor: Theme.of(context)
                          .colorScheme
                          .primaryContainer,
                      dotColor: Theme.of(context).colorScheme.surfaceContainer,
                      dotHeight: 12,
                      dotWidth: 12,
                    ),
                    onDotClicked: (index) {
                      _controller.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.ease,
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  SizedBox(height: MediaQuery.of(context).padding.bottom),
                ],
              ),
            ),
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }
}
