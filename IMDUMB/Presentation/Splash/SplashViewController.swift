//
//  SplashViewController.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 18/05/26.
//

import UIKit

class SplashViewController: UIViewController {
    
    @IBOutlet weak var loadingIndicatorView: UIActivityIndicatorView!
    
    private let router = SplashRouter()

    override func viewDidLoad() {
        super.viewDidLoad()
        router.viewController = self
        setupViews()
        fetchRemoteConfig()
    }
    
    func setupViews() {
        loadingIndicatorView.startAnimating()
        loadingIndicatorView.style = .large
    }
    
    func fetchRemoteConfig() {
        Task {
            do {
                try await FirebaseRemoteConfigManager.shared.fetchConfig()
            } catch {
                print(error)
            }
            navigateToHome()
        }
    }
    
}

private extension SplashViewController {
    
    func navigateToHome() {
        let homeVC = HomeRouter.createModule()
        navigationController?.setViewControllers([homeVC], animated: true)
    }
    
}
