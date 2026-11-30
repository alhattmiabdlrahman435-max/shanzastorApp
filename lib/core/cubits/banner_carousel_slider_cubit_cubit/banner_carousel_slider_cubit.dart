import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:t_store/core/cubits/safe_emit_mixin.dart';

part 'banner_carousel_slider_state.dart';

class BannerCarouselSliderCubit extends Cubit<BannerCarouselSliderState>
    with SafeEmitMixin<BannerCarouselSliderState> {
  BannerCarouselSliderCubit() : super(BannerCarouselSliderInitial());

  int selectedIndex = 0;
  void changeIndex(int index) {
    selectedIndex = index;
    emit(BannerCarouselSliderChanged(selectedIndex: selectedIndex));
  }
}
