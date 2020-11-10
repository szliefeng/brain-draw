import 'package:flutter/material.dart';

import 'sound_player.dart';

//  with WidgetsBindingObserver, BgmMixin
mixin BgmMixin<T extends StatefulWidget> on State<T>, WidgetsBindingObserver {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      //后台->前台
      SoundPlayer.instance.startMusic();
    } else if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      //前台->后台
      SoundPlayer.instance.pauseMusic();
    }
  }
}
