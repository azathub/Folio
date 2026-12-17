import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_library/generated/locale_keys.g.dart';

class HomeNavigationBar extends StatefulWidget {
  const HomeNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final Function(int) onTap;

  @override
  State<HomeNavigationBar> createState() => _HomeNavigationBarState();
}

class _HomeNavigationBarState extends State<HomeNavigationBar> {
  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      onDestinationSelected: (int index) {
        widget.onTap(index);
      },
      indicatorColor: Theme.of(context).colorScheme.primaryContainer,
      selectedIndex: widget.currentIndex,
      destinations: [
        NavigationDestination(
          icon: Icon(
            Icons.auto_stories_rounded,
            color: widget.currentIndex == 0
                ? Theme.of(context).colorScheme.onPrimaryContainer
                : Theme.of(context).colorScheme.onSurface,
          ),
          label: LocaleKeys.navBarBookshelf.tr(),
        ),
        NavigationDestination(
          icon: Icon(
            Icons.bar_chart_rounded,
            color: widget.currentIndex == 1
                ? Theme.of(context).colorScheme.onPrimaryContainer
                : Theme.of(context).colorScheme.onSurface,
          ),
          label: LocaleKeys.navBarStatistics.tr(),
        ),
        NavigationDestination(
          icon: Icon(
            Icons.auto_awesome,
            color: widget.currentIndex == 2
                ? Theme.of(context).colorScheme.onPrimaryContainer
                : Theme.of(context).colorScheme.onSurface,
          ),
          label: LocaleKeys.navBarAI.tr(),
        ),
        NavigationDestination(
          icon: Icon(
            Icons.edit_note_rounded,
            color: widget.currentIndex == 3
                ? Theme.of(context).colorScheme.onPrimaryContainer
                : Theme.of(context).colorScheme.onSurface,
          ),
          label: LocaleKeys.navBarNotes.tr(),
        ),
        NavigationDestination(
          icon: Icon(
            Icons.settings_rounded,
            color: widget.currentIndex == 4
                ? Theme.of(context).colorScheme.onPrimaryContainer
                : Theme.of(context).colorScheme.onSurface,
          ),
          label: LocaleKeys.navBarSettings.tr(),
        ),
      ],
    );
  }
}
