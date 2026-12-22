import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:squarewave/ui/squarewave_app.dart';

void main() {
  runApp(ProviderScope(child: const SquarewaveApp()));
}
