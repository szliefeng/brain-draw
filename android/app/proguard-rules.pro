# ============================================================
# brain-draw 应用专属 ProGuard/R8 规则
# 说明：Flutter 引擎的规则由 flutter_proguard_rules.pro 自动提供
# ============================================================

# ---------- Firebase ----------
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.firebase.**
-dontwarn com.google.android.gms.**

# ---------- WorkManager + Room ----------
# R8 full mode 会通过字符串反射加载 Room 生成的 *_Impl 类，
# 若被当作未使用类移除，启动时会崩：
#   Failed to create an instance of androidx.work.impl.WorkDatabase
-keep class androidx.work.** { *; }
-keep class androidx.room.** { *; }
-keep class androidx.sqlite.** { *; }
-keep class * extends androidx.room.RoomDatabase { *; }
-keep class * extends androidx.room.RoomDatabase$* { *; }
-dontwarn androidx.work.**
-dontwarn androidx.room.**
-dontwarn androidx.sqlite.**

# Firebase Crashlytics（官方推荐规则）
-keepattributes SourceFile,LineNumberTable
-keep class com.google.firebase.crashlytics.** { *; }

# ---------- Google Mobile Ads / AdMob ----------
-keep class com.google.android.gms.ads.** { *; }
-dontwarn com.google.android.gms.ads.**

# ---------- 广告中介 SDK（保留 JNI 与反射入口）----------
-keep class com.unity3d.** { *; }
-dontwarn com.unity3d.**
-keep class com.ironsource.** { *; }
-dontwarn com.ironsource.**
-keep class com.applovin.** { *; }
-dontwarn com.applovin.**
-keep class com.vungle.** { *; }
-dontwarn com.vungle.**
-keep class com.facebook.** { *; }
-dontwarn com.facebook.**
-keep class com.pangle.** { *; }
-dontwarn com.pangle.**
-keep class by.bytedance.** { *; }
-dontwarn by.bytedance.**
-keep class com.google.ads.mediation.** { *; }
-dontwarn com.google.ads.mediation.**

# ---------- 友盟 (UMeng) ----------
-keep class com.umeng.** { *; }
-keep class com.uc.** { *; }
-keep class com.efs.** { *; }
-dontwarn com.umeng.**
-dontwarn com.uc.**
-dontwarn com.efs.**

# ---------- TensorFlow Lite ----------
-keep class org.tensorflow.** { *; }
-dontwarn org.tensorflow.**
-keep class com.google.ai.edge.litert.** { *; }
-dontwarn com.google.ai.edge.litert.**

# ---------- 网络库 ----------
-keep class okhttp3.** { *; }
-dontwarn okhttp3.**
-keep class okio.** { *; }
-dontwarn okio.**

# ---------- 反射 / 注解 ----------
-keepattributes *Annotation*
-keepattributes Signature
-keepattributes InnerClasses,EnclosingMethod

# ---------- 保留枚举（广告/统计 SDK 常用）----------
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# ---------- 保留 JNI native 方法 ----------
-keepclasseswithmembernames class * {
    native <methods>;
}

# ---------- 保留 Parcelable 实现 ----------
-keep class * implements android.os.Parcelable {
    public static final android.os.Parcelable$Creator *;
}

# ---------- 友盟统计需要在 AndroidManifest 中通过类名反射 ----------
-keep public class com.umeng.commonsdk.UMConfigure { *; }

# ---------- flutter_ad_manager_plugin（本地 git 插件）----------
-keep class com.game.** { *; }
