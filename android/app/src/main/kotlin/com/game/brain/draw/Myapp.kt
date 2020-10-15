package com.game.brain.draw

import android.app.Activity
import android.content.Context
import androidx.multidex.MultiDex
import com.ew.sdk.BaseApplication
import com.umeng.commonsdk.UMConfigure
import io.flutter.plugin.common.PluginRegistry
import io.flutter.plugins.firebasemessaging.FlutterFirebaseMessagingService
import io.flutter.plugin.common.PluginRegistry.PluginRegistrantCallback
import io.flutter.view.FlutterMain

class Myapp : BaseApplication(), PluginRegistrantCallback {

    private var mCurrentActivity: Activity? = null

    override fun onCreate() {
        super.onCreate()
        FlutterMain.startInitialization(this)
        FlutterFirebaseMessagingService.setPluginRegistrant(this)
        UMConfigure.preInit(this,"5ef2f6c8895cca02380001b2","Google")
    }

    override fun attachBaseContext(base: Context?) {
        super.attachBaseContext(base)
        MultiDex.install(this)
    }

    fun getCurrentActivity(): Activity {
        return mCurrentActivity!!
    }

    fun setCurrentActivity(mCurrentActivity: Activity) {
        this.mCurrentActivity = mCurrentActivity
    }

    override fun registerWith(registry: PluginRegistry?) {
    }
}