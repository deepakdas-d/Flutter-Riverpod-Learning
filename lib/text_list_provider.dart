import 'package:flutter_riverpod/flutter_riverpod.dart';

// StateNotifier that holds a list of strings
class TextListNotifier extends StateNotifier<List<String>> {
  TextListNotifier() : super([]);

  void addItem(String item) {
    if (item.isNotEmpty) {
      state = [...state, item];
    }
  }
}

// Provider
final textListProvider = StateNotifierProvider<TextListNotifier, List<String>>((
  ref,
) {
  return TextListNotifier();
});
