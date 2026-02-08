class AuthRepository {
  Future<void> login({
    required String email,
    required String password,
  }) async{
    Future.delayed(const Duration(seconds: 2));

    if(email == 'user@gmail.com' && password == 'qwerty'){
      return;
    }else{
      throw Exception('Неверный email или пароль');
    }
  }
}