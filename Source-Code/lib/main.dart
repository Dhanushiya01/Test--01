import 'package:flutter/material.dart';

import 'app/learna_app.dart';
import 'services/progress_storage.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const LearnaApp(store: SharedPreferencesProgressStore()));
}
