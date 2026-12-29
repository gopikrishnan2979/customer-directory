import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/network/api_client.dart';
import 'features/customers/data/repositories/customer_repository_impl.dart';
import 'features/customers/data/sources/customer_local_source.dart';
import 'features/customers/data/sources/customer_remote_source.dart';
import 'features/settings/theme_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferences = SharedPreferencesAsync();
  final themeStore = ThemeStore(preferences);

  runApp(
    CustomerDirectoryApp(
      repository: CustomerRepositoryImpl(
        remote: CustomerRemoteSource(createApiClient()),
        local: CustomerLocalSource(preferences),
      ),
      themeStore: themeStore,
      // Read before the first frame, so the wrong theme never flashes.
      initialTheme: await themeStore.read(),
      font: (style) => GoogleFonts.figtree(textStyle: style),
    ),
  );
}
