package com.game.brain.draw

import android.app.Activity
import android.content.Context
import androidx.multidex.MultiDex
import com.windhunter.sdk.BaseApplication
import io.flutter.view.FlutterMain

class Myapp : BaseApplication() {

    private var mCurrentActivity: Activity? = null

    override fun onCreate() {
        super.onCreate()

        FlutterMain.startInitialization(this)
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
}