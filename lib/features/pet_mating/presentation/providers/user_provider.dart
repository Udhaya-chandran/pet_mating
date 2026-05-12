import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserState {
  final String name;
  final bool isPremium;
  final bool isAuthenticated;

  UserState({
    this.name = 'Alexander Sterling',
    this.isPremium = false,
    this.isAuthenticated = false,
  });

  UserState copyWith({
    String? name,
    bool? isPremium,
    bool? isAuthenticated,
  }) {
    return UserState(
      name: name ?? this.name,
      isPremium: isPremium ?? this.isPremium,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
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

  void login() {
    state = state.copyWith(isAuthenticated: true);
  }

  void logout() {
    state = state.copyWith(isAuthenticated: false);
  }
}

final userProvider = NotifierProvider<UserNotifier, UserState>(() {
  return UserNotifier();
});
