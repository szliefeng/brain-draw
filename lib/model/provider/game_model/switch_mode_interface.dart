import 'package:bestBrain/model/bean/game_profile_bean.dart';

abstract class SwitchModeInterface {

  ///切换其他的模式，用在下一关时候
  void switchMode(BaseGameBean bean);

}