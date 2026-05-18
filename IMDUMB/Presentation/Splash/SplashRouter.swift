//
//  SplashRouter.swift
//  IMDUMB
//
//  Created by Diego Pacheco on 18/05/26.
//

import Foundation

import UIKit

final class SplashRouter {

    weak var viewController:
        UIViewController?

    func navigateToHome() {
        let homeVC = HomeRouter.createModule()
        viewController?.navigationController?.setViewControllers([homeVC], animated: true)
    }
    
}
