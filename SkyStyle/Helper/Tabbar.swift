//
//  Tabbar.swift
//  SkyStyle
//
//  Created by Ferid on 24.02.26.
//

import UIKit

final class Tabbar: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()

        setupTabs()
    }

    private func setupTabs() {
        let homeVM = HomeVM()
        let homeVC = HomeController(vm: homeVM)
        homeVC.title = "Home"

        let homeNav = UINavigationController(rootViewController: homeVC)
        homeNav.tabBarItem = UITabBarItem(
            title: "Home",
            image: UIImage(systemName: "house"),
            selectedImage: UIImage(systemName: "house.fill")
        )

        let forecastVC = FiveDayForecastController()
        forecastVC.title = "Forecast"

        let forecastNav = UINavigationController(rootViewController: forecastVC)
        forecastNav.tabBarItem = UITabBarItem(
            title: "Forecast",
            image: UIImage(systemName: "cloud.sun"),
            selectedImage: UIImage(systemName: "cloud.sun.fill")
        )

        viewControllers = [homeNav, forecastNav]
    }
}
