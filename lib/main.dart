import 'package:flutter/material.dart';
import 'package:machine_test_ociuz/app.dart';
import 'package:machine_test_ociuz/injector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setUp();
  runApp(const MyApp());
}
