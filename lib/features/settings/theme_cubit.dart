import 'package:flutter/material.dart' show Brightness, ThemeMode;
import 'package:flutter_bloc/flutter_bloc.dart';

import 'theme_store.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit({required this._store, required ThemeMode initial}) : super(initial);

  final ThemeStore _store;

  /// Switches away from the theme on screen, which may come from the system.
  Future<void> toggle(Brightness current) {
    final mode = current == Brightness.dark ? ThemeMode.light : ThemeMode.dark;
    emit(mode);
    return _store.write(mode);
  }
}
