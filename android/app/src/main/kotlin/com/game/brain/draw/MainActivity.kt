package com.game.brain.draw

import com.windhunter.sdk.SDKAgent


import androidx.annotation.NonNull;
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugins.GeneratedPluginRegistrant

class MainActivity: FlutterActivity() {

  override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
    GeneratedPluginRegistrant.registerWith(flutterEngine)
  }

  override fun onResume() {
    super.onResume()
    SDKAgent.onResume(this)
  }

  override fun onPause() {
    super.onPause()
    SDKAgent.onPause(this)
  }

  override fun onDestroy() {
    SDKAgent.onDestroy(this)
    super.onDestroy()
  }
}
