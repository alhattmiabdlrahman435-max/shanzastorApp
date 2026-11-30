import 'package:flutter_bloc/flutter_bloc.dart';

/// Mixin for [Cubit] instances that ensures [emit] is only invoked if the cubit is not closed.
///
/// Prevents `StateError: Bad state: Cannot emit new states after calling close` when asynchronous
/// network or repository requests complete after a cubit has been disposed (e.g. navigation, widget unmount, hot restart).
mixin SafeEmitMixin<S> on Cubit<S> {
  @override
  void emit(S state) {
    if (!isClosed) {
      super.emit(state);
    }
  }
}
