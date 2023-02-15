import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/firebase_providers.dart';
import '../../../models/user_model.dart';
import '../repository/auth_repository.dart';

final authControllerProvider = Provider(
  (ref) => AuthController(
    authRepository: ref.read(authRepositoryProvider), ref: ref,
  ),
);
final userDataAuthProvider = FutureProvider((ref) {
  final authController = ref.watch(authControllerProvider);
  return authController.getUserData();
});

class AuthController {
  final AuthRepository _authRepository;
  final ProviderRef _ref;

  AuthController({required AuthRepository authRepository,required ProviderRef ref})
      : _authRepository = authRepository, _ref = ref ;

  Future<UserModel?> getUserData() async {
    UserModel? user = await _authRepository.getCurrentUserData();
    return user;
  }



  void signWithGoogle(BuildContext context) {
    _authRepository.signInWithGoogle(context);
  }
}
