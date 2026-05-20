import 'package:flutter/cupertino.dart';
import 'package:xframe_mobile/ui/tokens.dart';

/// Bottom action sheet for attaching photos, files, or scanned documents.
/// Prototype-only — does not actually attach anything.
Future<void> showAttachmentSheet(BuildContext context) {
  return showCupertinoModalPopup<void>(
    context: context,
    builder: (ctx) => CupertinoActionSheet(
      title: const Text('Attach to message'),
      message: const Text(
        'Voice, images, and PDFs ship in Phase 6.\n'
        'This is a prototype preview.',
      ),
      actions: [
        CupertinoActionSheetAction(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(CupertinoIcons.camera, size: 20),
              SizedBox(width: XfTokens.space2),
              Text('Take photo'),
            ],
          ),
        ),
        CupertinoActionSheetAction(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(CupertinoIcons.photo, size: 20),
              SizedBox(width: XfTokens.space2),
              Text('Choose from library'),
            ],
          ),
        ),
        CupertinoActionSheetAction(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(CupertinoIcons.doc, size: 20),
              SizedBox(width: XfTokens.space2),
              Text('Attach PDF'),
            ],
          ),
        ),
        CupertinoActionSheetAction(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Icon(CupertinoIcons.doc_text_viewfinder, size: 20),
              SizedBox(width: XfTokens.space2),
              Text('Scan document'),
            ],
          ),
        ),
      ],
      cancelButton: CupertinoActionSheetAction(
        isDefaultAction: true,
        onPressed: () => Navigator.of(ctx).pop(),
        child: const Text('Cancel'),
      ),
    ),
  );
}
