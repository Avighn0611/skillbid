import 'package:flutter/material.dart';

/// Global theme mode notifier.
/// Set [themeNotifier.value] from anywhere to switch the entire app's theme.
final ValueNotifier<ThemeMode> themeNotifier =
    ValueNotifier<ThemeMode>(ThemeMode.system);
