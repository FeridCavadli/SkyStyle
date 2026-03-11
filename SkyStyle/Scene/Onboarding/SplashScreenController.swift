//
//  ViewController.swift
//  SkyStyle
//
//  Created by Ferid on 24.02.26.
//

import UIKit
import CoreLocation

class SplashScreenController: BaseController {

    var currentProgress: Float = 0.0
    var timer: Timer?

    private lazy var logoView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.cornerRadius = 24
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private lazy var logoHangerImage: UIImageView = {
        let iv = UIImageView()
        let config = UIImage.SymbolConfiguration(weight: .bold)
        iv.image = UIImage(systemName: "hanger", withConfiguration: config)
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.tintColor = .systemBlue
        return iv
    }()

    private lazy var cloudView: UIView = {
        let v = UIView()
        v.backgroundColor = .systemBlue
        v.layer.cornerRadius = 16
        v.translatesAutoresizingMaskIntoConstraints = false
        return v
    }()

    private lazy var logoCloudImage: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(systemName: "cloud.fill")
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.tintColor = .white
        return iv
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.text = "SkyStyle"
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 32, weight: .bold)
        label.textAlignment = .center
        return label
    }()

    private lazy var subtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Weather-ready outfits for your day"
        label.font = .systemFont(ofSize: 16)
        label.textColor = .gray
        label.textAlignment = .center
        return label
    }()

    private lazy var syncLabel: UILabel = {
        let label = UILabel()
        label.text = "Syncing forecast..."
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 14)
        label.textColor = .gray
        return label
    }()

    private lazy var percentLabel: UILabel = {
        let label = UILabel()
        label.text = "0%"
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 14)
        return label
    }()

    private lazy var progressView: UIProgressView = {
        let p = UIProgressView(progressViewStyle: .default)
        p.progressTintColor = .systemBlue
        p.trackTintColor = .systemGray5
        p.translatesAutoresizingMaskIntoConstraints = false
        return p
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .lightBlue
        startProgressTimer()

    }

    func startProgressTimer() {
        var percentInt = 0
        timer = .scheduledTimer(withTimeInterval: 0.05, repeats: true, block: { _ in
            self.progressView.progress += 0.04

            percentInt += 4
            self.percentLabel.text = String(percentInt) + "%"

            if self.progressView.progress == 1.0 {
                self.timer?.invalidate()
            }
        })
    }

    override func configureConstraints() {
        view.addSubview(logoView)
        logoView.addSubview(logoHangerImage)
        logoView.addSubview(cloudView)
        cloudView.addSubview(logoCloudImage)
        view.addSubview(titleLabel)
        view.addSubview(subtitleLabel)
        view.addSubview(syncLabel)
        view.addSubview(percentLabel)
        view.addSubview(progressView)
        NSLayoutConstraint.activate([
            logoView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -120),
            logoView.widthAnchor.constraint(equalToConstant: 128),
            logoView.heightAnchor.constraint(equalToConstant: 128),

            // logo image
            logoHangerImage.centerXAnchor.constraint(equalTo: logoView.centerXAnchor),
            logoHangerImage.centerYAnchor.constraint(equalTo: logoView.centerYAnchor),
            logoHangerImage.widthAnchor.constraint(equalToConstant: 60),
            logoHangerImage.heightAnchor.constraint(equalToConstant: 50),

            // cloud badge
            cloudView.topAnchor.constraint(equalTo: logoView.topAnchor, constant: -8),
            cloudView.trailingAnchor.constraint(equalTo: logoView.trailingAnchor, constant: 8),
            cloudView.widthAnchor.constraint(equalToConstant: 38),
            cloudView.heightAnchor.constraint(equalToConstant: 32),

            // cloud image
            logoCloudImage.centerXAnchor.constraint(equalTo: cloudView.centerXAnchor),
            logoCloudImage.centerYAnchor.constraint(equalTo: cloudView.centerYAnchor),
            logoCloudImage.widthAnchor.constraint(equalToConstant: 26),
            logoCloudImage.heightAnchor.constraint(equalToConstant: 22),

            titleLabel.topAnchor.constraint(equalTo: logoView.bottomAnchor, constant: 24),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            subtitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            syncLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            syncLabel.bottomAnchor.constraint(equalTo: progressView.topAnchor, constant: -8),

            // percent label
            percentLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            percentLabel.centerYAnchor.constraint(equalTo: syncLabel.centerYAnchor),

            progressView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            progressView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40),
            progressView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -60)
        ])
    }
}

