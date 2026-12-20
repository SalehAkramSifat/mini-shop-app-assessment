import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Tabs available in the root bottom navigation bar.
enum NavbarTab { home, cart, settings }

/// Manages the active tab index for the bottom navigation bar.
class NavbarIndexNotifier extends Notifier<int> {
  @override
  int build() => NavbarTab.home.index;

  void setIndex(int index) {
    if (index >= 0 && index < NavbarTab.values.length) {
      state = index;
    }
  }

  void setTab(NavbarTab tab) {
    state = tab.index;
  }
}

final navbarIndexProvider = NotifierProvider<NavbarIndexNotifier, int>(
  NavbarIndexNotifier.new,
);
