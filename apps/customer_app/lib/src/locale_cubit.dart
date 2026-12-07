import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// The app language, Arabic or English. Starts from the device language.
// shortcut: not persisted, resets on restart; persist it with the Phase 1 language picker.
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit()
    : super(
        WidgetsBinding.instance.platformDispatcher.locale.languageCode == 'ar'
            ? _ar
            : _en,
      );

  static const _ar = Locale('ar');
  static const _en = Locale('en');

  void toggle() => emit(state.languageCode == 'ar' ? _en : _ar);
}
