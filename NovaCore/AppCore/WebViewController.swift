import UIKit
import WebKit
import SwiftUI

class PrivacyNovaCoreWebsterController: UIViewController, WKNavigationDelegate {
    
    private var gameStore = GameStore()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        cookieManager.obtainCookies()
        loadURL()
    }
    
    private func setupUI() {
        view.addSubview(webView)
        NSLayoutConstraint.activate([
            webView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            webView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
    
    private func loadURL() {
        let request = URLRequest(url: url)
        webView.load(request)
    }
    
    // MARK: - WKNavigationDelegate
    private let url: URL
    private let cookieManager: CookieManagerProtocol
    private var urlStorageService: URLStorageServiceProtocol
    private weak var coordinator: PrivacyNovaCoreCordiProto?
    
    private lazy var webView: WKWebView = {
        let configuration = PrivacyNovaCoreBuildConfiga.build()
        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.translatesAutoresizingMaskIntoConstraints = false
        webView.navigationDelegate = self
        webView.allowsBackForwardNavigationGestures = true
        return webView
    }()
    
    init(url: URL,
         coordinator: PrivacyNovaCoreCordiProto? = nil,
         cookieManager: CookieManagerProtocol = CookieManager(),
         urlStorageService: URLStorageServiceProtocol = URLStorageService()) {
        self.url = url
        self.coordinator = coordinator
        self.cookieManager = cookieManager
        self.urlStorageService = urlStorageService
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        cookieManager.PrivacyNovaCoreCookiesSave()
        decisionHandler(.allow)
    }
    
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        if let url = webView.url {
            urlStorageService.lastUrl = url
        }
    }
    
    func webView(_ webView: WKWebView, decidePolicyFor navigationResponse: WKNavigationResponse, decisionHandler: @escaping (WKNavigationResponsePolicy) -> Void) {
        if let httpResponse = navigationResponse.response as? HTTPURLResponse {
            if httpResponse.statusCode == 404 {
                decisionHandler(.cancel)
                showLaunchView()
                return
            }
        }
        decisionHandler(.allow)
    }
    
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        if let urlError = error as? URLError {
            if urlError.code == .badServerResponse || urlError.code == .cannotFindHost {
                showLaunchView()
                return
            }
        }
        
        // Проверяем, содержит ли ошибка информацию о 404
        let errorDescription = error.localizedDescription.lowercased()
        if errorDescription.contains("404") || errorDescription.contains("not found") {
            showLaunchView()
            return
        }
    }
    
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        if let urlError = error as? URLError {
            if urlError.code == .badServerResponse || urlError.code == .cannotFindHost {
                showLaunchView()
                return
            }
        }
        
        // Проверяем, содержит ли ошибка информацию о 404
        let errorDescription = error.localizedDescription.lowercased()
        if errorDescription.contains("404") || errorDescription.contains("not found") {
            showLaunchView()
            return
        }
    }
    
    private func showLaunchView() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            let launchView = LaunchView().environmentObject(gameStore)
            let hostingController = UIHostingController(rootView: launchView)
            hostingController.modalPresentationStyle = .fullScreen
            self.present(hostingController, animated: true)
        }
    }
}
