import UIKit
import AppMetricaCore
import SwiftUI

class LaunchViewController: UIViewController {
    
    private var gameStore = GameStore()
    
    private var backgroundGradient: CAGradientLayer!
    private var loadingLabel: UILabel!
    private var emojiViews: [UILabel] = []
    
    private let coordinator: PrivacyNovaCoreCordiProto?
    private let urlValidationService: URLValidationServiceProtocol
    private let configService: ConfigServiceProtocol
    
    init(coordinator: PrivacyNovaCoreCordiProto? = nil,
         urlValidationService: URLValidationServiceProtocol,
         configService: ConfigServiceProtocol) {
        self.coordinator = coordinator
        self.urlValidationService = urlValidationService
        self.configService = configService
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
//        startAnimations()
        navigateAfterDelay()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        backgroundGradient.frame = view.bounds
    }
    
    private func setupUI() {
        backgroundGradient = CAGradientLayer()
        backgroundGradient.colors = [
            UIColor(red: 0, green: 0, blue: 0, alpha: 0).cgColor,
            UIColor(red: 0, green: 0, blue: 0, alpha: 0).cgColor,
            UIColor(red: 0, green: 0, blue: 0, alpha: 0).cgColor
        ]
        backgroundGradient.locations = [0.0, 0.5, 1.0]
        backgroundGradient.startPoint = CGPoint(x: 0.5, y: 0.0)
        backgroundGradient.endPoint = CGPoint(x: 0.5, y: 1.0)
        view.layer.insertSublayer(backgroundGradient, at: 0)
    }
    
    private func navigateAfterDelay() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0) { [weak self] in
            self?.navigateToNextScreen()
        }
    }
    
    private func showLaunchView() {
        let hasSeenOnboarding = UserDefaults.standard.bool(forKey: Constants.UserDefaultsKeys.hasSeenOnboarding)
        if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
            appDelegate.PrivacyNovaCoreRestrot = .portrait
        }
        guard view.window ?? UIApplication.shared.windows.first != nil else { return }
        let swiftUIView = LaunchView().environmentObject(gameStore)
        let hostingController = UIHostingController(rootView: swiftUIView)
        hostingController.modalPresentationStyle = .fullScreen
        present(hostingController, animated: true)
    }
    
    private func navigateToNextScreen() {
        urlValidationService.checkURLStatus { [weak self] PrivacyNovaCoreisGood in
            DispatchQueue.main.async {
                guard let self = self else { return }
                
                if PrivacyNovaCoreisGood {
                    if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
                        appDelegate.PrivacyNovaCoreRestrot = .all
                    }
                    
                    guard let gameURL = self.configService.gameURL?.absoluteString else {
                        return
                    }
                    
                    let deviceID = AppMetrica.deviceIDHash ?? ""
                    let link = "\(gameURL)?push=\(deviceID)&oneid=1"
                    
                    guard let url = URL(string: link) else {
                        return
                    }
                    
                    if let coordinator = self.coordinator {
                        coordinator.PrivacyNovaCoreShowweb(url: url)
                    } else {
                        let vc = PrivacyNovaCoreWebsterController(url: url)
                        vc.modalPresentationStyle = .fullScreen
                        self.present(vc, animated: true)
                    }
                } else {
                    self.showLaunchView()
                }
            }
        }
    }
}
