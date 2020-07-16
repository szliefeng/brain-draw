class SignInBean {
  final int awardNum;

  SignInState _state;

  SignInState get state => _state;

  set state(SignInState signInState) {
    this._state = signInState;
  }

  SignInBean({this.awardNum = 2, SignInState signInState = SignInState.ban}) {
    this._state = signInState;
  }
}

enum SignInState {
  ///禁止状态
  ban,

  ///待签到
  stay,

  ///已签到
  signIn
}
