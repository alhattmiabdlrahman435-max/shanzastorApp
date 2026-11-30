// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:t_store/core/theme/app_durations.dart';
import 'package:t_store/core/utils/helpers/helper_functions.dart';
import 'package:t_store/core/widgets/app_entry_gate.dart';
import 'package:t_store/features/auth/presentation/views/login/login_view.dart';

part 'on_boarding_state.dart';

class OnBoardingCubit extends Cubit<OnBoardingState> {
  OnBoardingCubit() : super(OnBoardingInitial());

  final PageController pageController = PageController();
  int currentIndex = 0;

  void _goToPage(int index, {Duration duration = AppDurations.normal}) {
    if (!pageController.hasClients) return;
    if (duration == Duration.zero) {
      pageController.jumpToPage(index);
    } else {
      pageController.animateToPage(
        index,
        duration: duration,
        curve: AppDurations.standardCurve,
      );
    }
  }

  void dotNavigationClicked(int index) {
    currentIndex = index;
    _goToPage(index);
    emit(OnBoardingUpdateIndicator());
  }

  Future<void> _markOnboardingSeen() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppEntryGate.hasSeenOnboardingKey, true);
    } catch (_) {}
  }

  void goToNextPage(BuildContext context) {
    if (currentIndex < 2) {
      currentIndex++;
      _goToPage(currentIndex, duration: AppDurations.effective(context));
      emit(OnBoardingUpdateIndicator());
    } else {
      _markOnboardingSeen();
      THelperFunctions.navigateReplacementToScreen(context, const LoginView());
    }
  }

  void updatePageIndicator(int index) {
    currentIndex = index;
    emit(OnBoardingUpdateIndicator());
  }

  void skipPage() {
    currentIndex = 2;
    _goToPage(currentIndex);
    _markOnboardingSeen();
    emit(OnBoardingUpdateIndicator());
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}
