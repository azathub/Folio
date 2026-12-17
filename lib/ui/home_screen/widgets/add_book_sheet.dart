import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_library/generated/locale_keys.g.dart';

class AddBookSheet extends StatefulWidget {
  const AddBookSheet({
    super.key,
    required this.addManually,
    required this.searchInOpenLibrary,
    required this.scanBarcode,
  });

  final Function() addManually;
  final Function() searchInOpenLibrary;
  final Function() scanBarcode;

  @override
  State<AddBookSheet> createState() => _AddBookSheetState();
}

class _AddBookSheetState extends State<AddBookSheet> {
  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (Platform.isAndroid)
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                child: Container(
                  height: 5,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurfaceVariant
                        .withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
              ),
            ListTile(
              title: Text(LocaleKeys.add_manually.tr()),
              leading: Icon(
                Icons.keyboard_rounded,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: widget.addManually,
            ),
            ListTile(
              title: Text(LocaleKeys.add_search.tr()),
              leading: Icon(
                Icons.search_rounded,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: widget.searchInOpenLibrary,
            ),
            Opacity(
              opacity: (Platform.isAndroid || Platform.isIOS) ? 1.0 : 0.5,
              child: ListTile(
                title: Text(LocaleKeys.add_scan.tr()),
                leading: Icon(
                  Icons.document_scanner_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
                onTap: widget.scanBarcode,
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
