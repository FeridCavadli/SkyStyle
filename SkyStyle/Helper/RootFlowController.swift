//
//  RootFlowController.swift
//  SkyStyle
//
//  Created by Ferid on 26.02.26.
//

import UIKit

class RootFlowController {
    let window: UIWindow

    init(window: UIWindow) {
        self.window = window
    }

    func start() {
        showSplash()
    }

    private func showSplash() {
        let nav = UINavigationController(
            rootViewController: SplashScreenController()
        )
        window.rootViewController = nav

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            if UserDefaults.standard.bool(forKey: "hasSeenOnboarding") {
                self.showMainTabBar()
            } else {
                self.showOnboarding()
            }
        }
    }

    private func showOnboarding() {
        let nav = UINavigationController(
            rootViewController: FirstOnboardingViewController()
        )
        self.window.rootViewController = nav
    }

    private func showMainTabBar() {
        window.rootViewController = Tabbar()
    }
}
