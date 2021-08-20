package com.game.brain.draw

import android.content.Context
import androidx.multidex.MultiDex
import com.umeng.commonsdk.UMConfigure
import io.flutter.app.FlutterApplication

class Myapp : FlutterApplication() {

    override fun onCreate() {
        super.onCreate()
        UMConfigure.preInit(this, "5ef2f6c8895cca02380001b2", "Google")
    }

    override fun attachBaseContext(base: Context?) {
        super.attachBaseContext(base)
        MultiDex.install(this)
    }
}