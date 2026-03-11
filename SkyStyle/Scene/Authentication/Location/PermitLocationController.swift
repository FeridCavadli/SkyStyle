//
//  PermitLocationController.swift
//  SkyStyle
//
//  Created by Ferid on 26.02.26.
//

import UIKit

final class AllowLocationViewController: UIViewController {


    // MARK: - UI Elements

    let allowLocationVM = PermitLocationVM()
    let homeVM = HomeVM()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Allow location to get weather for your city"
        label.font = .systemFont(ofSize: 22, weight: .bold)
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.text = "We use your location to provide accurate forecasts and personalized outfit suggestions tailored to your environment."
        label.font = .systemFont(ofSize: 16)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let allowButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Allow Location", for: .normal)
        button.backgroundColor = .systemBlue
        button.tintColor = .white
        button.layer.cornerRadius = 14
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        return button
    }()

    private let manualButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Enter City Manually", for: .normal)
        button.backgroundColor = .systemGray5
        button.tintColor = .label
        button.layer.cornerRadius = 14
        button.titleLabel?.font = .systemFont(ofSize: 16, weight: .medium)
        return button
    }()

    private let stackView: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 20
        stack.alignment = .fill
        return stack
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        setupActions()
    }

    // MARK: - Setup

    private func setupUI() {
        view.addSubview(stackView)

        stackView.translatesAutoresizingMaskIntoConstraints = false

        stackView.addArrangedSubview(titleLabel)
        stackView.addArrangedSubview(descriptionLabel)
        stackView.addArrangedSubview(allowButton)
        stackView.addArrangedSubview(manualButton)

        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),

            allowButton.heightAnchor.constraint(equalToConstant: 52),
            manualButton.heightAnchor.constraint(equalToConstant: 52)
        ])
    }

    private func setupActions() {
        allowButton.addTarget(self, action: #selector(didTapAllow), for: .touchUpInside)
        manualButton.addTarget(self, action: #selector(didTapManual), for: .touchUpInside)
    }

    // MARK: - Actions

    @objc private func didTapAllow() {
        allowLocationVM.getLocation()
        
        allowLocationVM.onLocationRecieved = { lat, lon in
            self.homeVM.fetchWeather(lat: lat, lon: lon)
        }
        allowLocationVM.success = {
            self.navigationController?
                .pushViewController(
                    HomeController(vm: self.homeVM),
                    animated: true
                )
        }
        allowLocationVM.failure = { error in
            print(error)
            self.showSettingsAlert()
        }
    }

    @objc private func didTapManual() {
        self.dismiss(animated: true)
    }

    private func showSettingsAlert() {
        let alert = UIAlertController(
            title: "Location Disabled",
            message: "Please enable location access in Settings.",
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Open Settings", style: .default) { _ in
            if let url = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(url)
            }
        })
        present(alert, animated: true)
    }
}
