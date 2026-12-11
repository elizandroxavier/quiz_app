import 'package:material_ui/material_ui.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.light;

  ThemeMode get mode => _mode;
  bool get escuro => _mode == ThemeMode.dark;

  void alternar() {
    _mode = escuro ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
