import 'package:example/app/app.dart';
import 'package:example/app/di/injection.dart';
import 'package:flutter/widgets.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const StarterApp());
}
