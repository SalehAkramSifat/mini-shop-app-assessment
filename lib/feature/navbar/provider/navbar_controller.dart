import 'package:flutter_riverpod/flutter_riverpod.dart';

enum NavbarTab { home, cart, settings }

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
