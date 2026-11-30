// ignore_for_file: depend_on_referenced_packages

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_store/core/cubits/safe_emit_mixin.dart';
import 'package:t_store/features/personalization/presentation/views/settings_view.dart';
import 'package:t_store/features/shop/presentation/views/home_view.dart';
import 'package:t_store/features/shop/presentation/views/orders_view.dart';
import 'package:t_store/features/shop/presentation/views/store_view.dart';
import 'package:t_store/features/shop/presentation/views/wishlist_view.dart';

part 'navigation_menu_state.dart';

/// NavigationMenuCubit manages the active bottom navigation tab.
/// Implements lazy tab activation so only visited tabs are mounted and preserved in memory,
/// eliminating simultaneous background queries and UI freeze on application launch.
class NavigationMenuCubit extends Cubit<NavigationMenuState>
    with SafeEmitMixin<NavigationMenuState> {
  NavigationMenuCubit() : super(NavigationMenuInitial()) {
    _loadedIndices.add(0);
  }

  int selectedIndex = 0;
  final Set<int> _loadedIndices = {0};

  bool isScreenLoaded(int index) => _loadedIndices.contains(index);

  final screensList = const [
    HomeView(),
    StoreView(),
    WishlistView(),
    OrdersView(showBack: false),
    SettingsView(),
  ];

  void changeIndex(int index) {
    if (selectedIndex == index && _loadedIndices.contains(index)) return;
    selectedIndex = index;
    _loadedIndices.add(index);
    emit(NavigationMenuChanged(selectedIndex: selectedIndex));
  }

  Widget getScreen() {
    return screensList[selectedIndex];
  }
}
