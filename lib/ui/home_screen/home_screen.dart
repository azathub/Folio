import 'dart:io';
import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:my_library/core/constants/constants.dart';
import 'package:my_library/core/themes/app_theme.dart';
import 'package:my_library/generated/locale_keys.g.dart';
import 'package:my_library/logic/bloc/theme_bloc/theme_bloc.dart';
import 'package:my_library/logic/cubit/selected_books_cubit.dart';
import 'package:my_library/ui/home_screen/widgets/widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentPageIndex = 0;

  late double appBarHeight;

  void _onFabPressed() {
    if (Platform.isIOS) {
      showCupertinoModalBottomSheet(
        context: context,
        expand: false,
        builder: (_) {
          return AddBookSheet(
            addManually: () {},
            searchInOpenLibrary: () {},
            scanBarcode: () {},
          );
        },
      );
    } else {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        builder: (_) {
          return AddBookSheet(
            addManually: () {},
            searchInOpenLibrary: () {},
            scanBarcode: () {},
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        if (themeState is SetThemeState) {
          AppTheme.init(themeState, context);
          return BlocBuilder<SelectedBooksCubit, List<int>>(
            builder: (context, list) {
              return Scaffold(
                appBar: list.isNotEmpty
                    ? _buildMultiSelectAppBar(context, list)
                    : _buildAppBar(context),
                floatingActionButton: _buildFAB(context, themeState, list),
                bottomNavigationBar: HomeNavigationBar(
                  currentIndex: currentPageIndex,
                  onTap: (index) {
                    setState(() {
                      currentPageIndex = index;
                    });
                  },
                ),
              );
            },
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }

  AppBar _buildMultiSelectAppBar(
    BuildContext context,
    List<int> multiSelectList,
  ) {
    return AppBar(
      title: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.close, size: 18),
            onPressed: () {
              context.read<SelectedBooksCubit>().resetSelection();
            },
          ),
          Text(
            '${LocaleKeys.selected.tr()} ${multiSelectList.length}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildFAB(
    BuildContext context,
    SetThemeState state,
    List<int> multiSelectList,
  ) {
    return currentPageIndex != 0
        ? const SizedBox.shrink()
        // : multiSelectList.isNotEmpty
        // ? MultiSelectFAB()
        : FloatingActionButton(
            onPressed: _onFabPressed,
            child: const Icon(Icons.add),
          );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    AppBar appBar = AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      title: const Row(
        children: [
          Text(
            Constants.appName,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      actions: [
        currentPageIndex == 0
            ? IconButton(onPressed: () {}, icon: const Icon(Icons.search))
            : const SizedBox(),
      ],
    );

    return Platform.isAndroid
        ? appBar
        : PreferredSize(
            preferredSize: Size(double.infinity, appBarHeight),
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                child: appBar,
              ),
            ),
          );
  }
}
