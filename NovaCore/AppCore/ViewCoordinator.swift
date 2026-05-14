import WebKit
import UIKit
import AppMetricaCore

final class PrivacyNovaCoreBuildConfiga {
    static func build() -> WKWebViewConfiguration {
        let configuration = WKWebViewConfiguration()
        configuration.defaultWebpagePreferences.allowsContentJavaScript = true
        configuration.allowsPictureInPictureMediaPlayback = true
        configuration.allowsAirPlayForMediaPlayback = true
        configuration.allowsInlineMediaPlayback = true
        
        let preferences = WKWebpagePreferences()
        preferences.preferredContentMode = .mobile
        configuration.defaultWebpagePreferences = preferences
        
        return configuration
    }
}

protocol PrivacyNovaCoreCordiProto: AnyObject {
    func start()
    func PrivacyNovaCoreShowweb(url: URL)
    func showOnboarding()
    func showMainApp()
}

final class PrivacyNovaCoreAppaCord: PrivacyNovaCoreCordiProto {
    private let window: UIWindow
    private let urlStorageService: URLStorageServiceProtocol
    private let configService: ConfigServiceProtocol
    private let urlValidationService: URLValidationServiceProtocol
    
    init(window: UIWindow,
         urlStorageService: URLStorageServiceProtocol,
         configService: ConfigServiceProtocol) {
        self.window = window
        self.urlStorageService = urlStorageService
        self.configService = configService
        self.urlValidationService = URLValidationService(configService: configService)
    }
    
    func start() {
        if let lastUrl = urlStorageService.lastUrl {
            PrivacyNovaCoreShowweb(url: lastUrl)
        } else {
            showLaunchScreen()
        }
    }
    
    func PrivacyNovaCoreShowweb(url: URL) {
        let PrivacyNovaCoreWebsterController = PrivacyNovaCoreWebsterController(url: url, coordinator: self)
        window.rootViewController = PrivacyNovaCoreWebsterController
        window.makeKeyAndVisible()
    }
    
    func showLaunchScreen() {
        let launchVC = LaunchViewController(
            coordinator: self,
            urlValidationService: urlValidationService,
            configService: configService
        )
        let navigationController = UINavigationController(rootViewController: launchVC)
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
    
    func showOnboarding() {
//        let onboardingVC = TheDeepEnigmaOnboardingVC()
//        window.rootViewController = onboardingVC
//        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: nil, completion: nil)
    }
    
    func showMainApp() {
//        let tabBarController = TheDeepEnigmaTabBarController()
//        window.rootViewController = tabBarController
//        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: nil, completion: nil)
    }
}

struct ConfigResponse: Codable {
    let game: String
}

protocol ConfigServiceProtocol {
    var gameURL: URL? { get }
    var longLink: URL? { get }
    func fetchGameURL(completion: @escaping (URL?) -> Void)
}

final class ConfigService: ConfigServiceProtocol {
    private let configURL: String
    private(set) var gameURL: URL?
    private(set) var longLink: URL?
    
    init(configURL: String = Constants.PrivacyNovaCoreLinker) {
        self.configURL = configURL
    }
    
    func fetchGameURL(completion: @escaping (URL?) -> Void) {
        guard let url = URL(string: configURL) else {
            completion(nil)
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            if let error = error {
                completion(nil)
                return
            }
            
            guard let data = data else {
                completion(nil)
                return
            }
            
            do {
                let config = try JSONDecoder().decode(ConfigResponse.self, from: data)
                let gameURLString = config.game
                
                guard let gameURL = URL(string: gameURLString) else {
                    completion(nil)
                    return
                }
                
                self?.gameURL = gameURL
                
                if let deviceID = AppMetrica.deviceIDHash {
                    self?.longLink = URL(string: "\(gameURLString)?push=\(deviceID)")
                } else {
                    self?.longLink = gameURL
                }
                
                completion(gameURL)
            } catch {
                completion(nil)
            }
        }
        
        task.resume()
    }
}


protocol CookieManagerProtocol {
    func obtainCookies()
    func PrivacyNovaCoreCookiesSave()
}

final class CookieManager: CookieManagerProtocol {
    private let userDefaults: UserDefaults
    private let cookieStorage: HTTPCookieStorage
    
    init(userDefaults: UserDefaults = .standard,
         cookieStorage: HTTPCookieStorage = .shared) {
        self.userDefaults = userDefaults
        self.cookieStorage = cookieStorage
    }
    
    func obtainCookies() {
        guard let data = userDefaults.object(forKey: Constants.UserDefaultsKeys.cookies) as? Data else {
            return
        }
        
        guard let cookies = try? NSKeyedUnarchiver.unarchivedObject(ofClass: NSArray.self, from: data) else {
            return
        }
        
        for cookie in cookies {
            if let cookieObject = cookie as? HTTPCookie {
                cookieStorage.setCookie(cookieObject)
            }
        }
    }
    
    func PrivacyNovaCoreCookiesSave() {
        let cookies = cookieStorage.cookies ?? []
        guard let data = try? NSKeyedArchiver.archivedData(withRootObject: cookies, requiringSecureCoding: false) else {
            return
        }
        userDefaults.set(data, forKey: Constants.UserDefaultsKeys.cookies)
    }
}

protocol URLStorageServiceProtocol {
    var lastUrl: URL? { get set }
}

final class URLStorageService: URLStorageServiceProtocol {
    private let userDefaults: UserDefaults
    
    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }
    
    var lastUrl: URL? {
        get {
            userDefaults.url(forKey: Constants.UserDefaultsKeys.lastUrl)
        }
        set {
            userDefaults.set(newValue, forKey: Constants.UserDefaultsKeys.lastUrl)
        }
    }
}

protocol URLValidationServiceProtocol {
    func checkURLStatus(completion: @escaping (Bool) -> Void)
}

final class URLValidationService: URLValidationServiceProtocol {
    private let configService: ConfigServiceProtocol
    
    init(configService: ConfigServiceProtocol) {
        self.configService = configService
    }
    
    func checkURLStatus(completion: @escaping (Bool) -> Void) {
        configService.fetchGameURL { [weak self] url in
            guard let url = url else {
                completion(false)
                return
            }
            
            let task = URLSession.shared.dataTask(with: url) { _, response, error in
                if let error = error {
                    completion(false)
                    return
                }
                
                guard let httpResponse = response as? HTTPURLResponse else {
                    completion(false)
                    return
                }
                
                completion(httpResponse.statusCode != 404)
            }
            
            task.resume()
        }
    }
}
