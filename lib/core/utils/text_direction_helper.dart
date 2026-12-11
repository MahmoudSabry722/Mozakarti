import 'package:flutter/widgets.dart';

/// Determines the appropriate [TextDirection] for [text] based on its characters,
/// falling back to the ambient [Directionality] when empty or neutral.
TextDirection getTextDirection(String text, BuildContext context) {
  final trimmed = text.trimLeft();
  if (trimmed.isEmpty) {
    return Directionality.of(context);
  }
  if (RegExp(r'[\u0600-\u06FF]').hasMatch(trimmed)) {
    return TextDirection.rtl;
  }
  if (RegExp(r'^[A-Za-z]').hasMatch(trimmed)) {
    return TextDirection.ltr;
  }
  return Directionality.of(context);
}
