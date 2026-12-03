import 'package:{{project_name}}/app/app.dart';
import 'package:{{project_name}}/app/di/injection.dart';
import 'package:flutter/widgets.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const StarterApp());
}
