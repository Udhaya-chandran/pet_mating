import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserState {
  final String name;
  final bool isPremium;

  UserState({
    this.name = 'Alexander Sterling',
    this.isPremium = false,
  });

  UserState copyWith({
    String? name,
    bool? isPremium,
  }) {
    return UserState(
      name: name ?? this.name,
      isPremium: isPremium ?? this.isPremium,
    );
  }
}

class UserNotifier extends Notifier<UserState> {
  @override
  UserState build() {
    return UserState();
  }

  void togglePremium() {
    state = state.copyWith(isPremium: !state.isPremium);
  }

  void setPremium(bool value) {
    state = state.copyWith(isPremium: value);
  }
}

final userProvider = NotifierProvider<UserNotifier, UserState>(() {
  return UserNotifier();
});
