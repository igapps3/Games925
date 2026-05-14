import UIKit
import SwiftUI
import AppMetricaCore

@main
class AppDelegate: UIResponder, UIApplicationDelegate {private var coordinator: PrivacyNovaCoreCordiProto?
    
    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        return PrivacyNovaCoreRestrot
    }
    private func PrivacyNovaCoreSetwin() {
        window = UIWindow(frame: UIScreen.main.bounds)
        
        window?.overrideUserInterfaceStyle = .dark
        
        let urlStorageService = URLStorageService()
        let configService = ConfigService()
        let urlValidationService = URLValidationService(configService: configService)
        
        coordinator = PrivacyNovaCoreAppaCord(
            window: window!,
            urlStorageService: urlStorageService,
            configService: configService
        )
        
        coordinator?.start()
    }

    var window: UIWindow?
    var PrivacyNovaCoreRestrot: UIInterfaceOrientationMask = .all
    
    
    
    private func PrivacyNovaCoreSetMetric() {
        let configuration = AppMetricaConfiguration(apiKey: Constants.appMetrica)
        AppMetrica.activate(with: configuration!)
    }
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        PrivacyNovaCoreSetMetric()
        PrivacyNovaCoreSetwin()
        return true
    }}
