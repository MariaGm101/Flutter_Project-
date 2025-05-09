import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProviderHelper {
  static T watch<T>(BuildContext context) {
    return Provider.of<T>(context, listen: true);
  }

  static T read<T>(BuildContext context) {
    return Provider.of<T>(context, listen: false);
  }

  static Widget consumer<T>({
    required BuildContext context,
    required Widget Function(BuildContext, T, Widget?) builder,
    Widget? child,
  }) {
    return Consumer<T>(
      builder: builder,
      child: child,
    );
  }
}
