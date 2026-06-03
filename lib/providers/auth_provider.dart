import 'package:flutter/material.dart';

import '../core/services/session_service.dart';

import '../models/user_model.dart';

import '../repositories/auth_repository.dart';

class AuthProvider
    extends ChangeNotifier {

  final AuthRepository _repository =
      AuthRepository();

  UserModel? currentUser;

  bool get isLogged =>
      currentUser != null;

  Future<void> autoLogin() async {

    final email = await SessionService.getUserEmail();

    if (email == null) return;

    final user =
        await _repository.getUserByEmail(
      email,
    );

    if (user != null) {

      currentUser = user;

      notifyListeners();
    }
  }

  Future<bool> login(

    String email,

    String password,

  ) async {

    final user =
        await _repository.login(
      email,
      password,
    );

    if (user != null) {

      currentUser = user;

      await SessionService
          .saveUserEmail(
        user.email,
      );

      notifyListeners();

      return true;
    }

    return false;
  }

  Future<void> register(
    UserModel user,
  ) async {

    await _repository.register(
      user,
    );
  }

  Future<void> logout() async {

    await SessionService.logout();

    currentUser = null;

    notifyListeners();
  }
}