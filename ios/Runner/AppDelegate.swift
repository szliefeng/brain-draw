import UIKit
import Flutter
import AppTrackingTransparency
import FBAudienceNetwork

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        if #available(iOS 10.0, *) {
            UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
        }
        GeneratedPluginRegistrant.register(with: self)

        // fb的跟踪先传false
        FBAdSettings.setAdvertiserTrackingEnabled(false)

        showATT()

        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    // iOS14 以上的idfa
    private func showATT(){
        if #available(iOS 14, *) {
            let attStatus = getATTStatus()

            if(attStatus == ATTrackingManager.AuthorizationStatus.notDetermined){
                // 还未决定 弹框提醒
                ATTrackingManager.requestTrackingAuthorization(completionHandler: {(status) in
                    NSLog("用户同意了")
                    FBAdSettings.setAdvertiserTrackingEnabled(true)
                })
            } else if (attStatus == ATTrackingManager.AuthorizationStatus.authorized){
                // 已经是同意状态
                FBAdSettings.setAdvertiserTrackingEnabled(true)
            }
        }


    }

    @available(iOS 14, *)
    private func getATTStatus () -> ATTrackingManager.AuthorizationStatus{
        let status = ATTrackingManager.trackingAuthorizationStatus
        if (status == ATTrackingManager.AuthorizationStatus.notDetermined) {
            NSLog("未决定")
        } else if (status == ATTrackingManager.AuthorizationStatus.restricted) {
            NSLog("限制")
        } else if (status == ATTrackingManager.AuthorizationStatus.denied) {
            NSLog("拒绝")
        } else if (status == ATTrackingManager.AuthorizationStatus.authorized) {
            NSLog("同意")
        }

        return status
    }
}
