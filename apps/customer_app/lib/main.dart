import 'package:flutter/widgets.dart';

import 'src/app.dart';
import 'src/di.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const WaslaApp());
}
