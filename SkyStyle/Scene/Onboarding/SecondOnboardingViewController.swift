//
//  SecondOnboardingViewController.swift
//  SkyStyle
//
//  Created by Ferid on 28.02.26.
//

import UIKit

class SecondOnboardingViewController: BaseController {


    private lazy var onboardImage: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(named: "onboardImage")
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.tintColor = .systemBlue
        return iv
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Your Personal Stylist"
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 30, weight: .bold)
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()

    private lazy var subtitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Discover curated outfit combinations tailored to your local temperature and style preferences."
        label.font = .systemFont(ofSize: 16)
        label.numberOfLines = 0
        label.textColor = .gray
        label.textAlignment = .center
        return label
    }()

    private let pageControl: UIPageControl = {
        let pc = UIPageControl()
        pc.numberOfPages = 3
        pc.currentPage = 1

        pc.currentPageIndicatorTintColor = .systemBlue
        pc.pageIndicatorTintColor = .systemGray4

        pc.translatesAutoresizingMaskIntoConstraints = false
        return pc
    }()

    var nextOnboarding: UIButton = {
        let b = UIButton()
        b.translatesAutoresizingMaskIntoConstraints = false
        b.setTitle("Continue ->", for: .normal)
        b.setTitleColor(.white, for: .normal)
        b.backgroundColor = .blue
        b .layer.cornerRadius = 24
        return b
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            title: "Skip",
            style: UIBarButtonItem.Style.prominent,
            target: self,
            action: #selector(skipForHome)
        )

        nextOnboarding
            .addTarget(
                self,
                action: #selector(stepByStepToHome),
                for: .touchUpInside
            )
    }

    @objc func skipForHome() {
        navigationController?
            .pushViewController(SignUpViewController(), animated: true)
        UserDefaults.standard.set(true, forKey: "hasSeenOnboarding")
    }

    @objc func stepByStepToHome() {
        let controller = ThirdOnboardingViewController()
        navigationController?.pushViewController(controller, animated: true)
//        UserDefaults.setValue(true, forKey: "hasSeenOnboarding")
    }

    override func configureConstraints() {
        view.addSubview(onboardImage)
        view.addSubview(titleLabel)
        view.addSubview(subtitleLabel)
        view.addSubview(pageControl)
        view.addSubview(nextOnboarding)
        NSLayoutConstraint.activate([
            onboardImage.topAnchor
                .constraint(equalTo: view.topAnchor, constant: 20),
            onboardImage.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            onboardImage.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),
            onboardImage.heightAnchor.constraint(equalToConstant: 340),
            titleLabel.topAnchor.constraint(equalTo: onboardImage.bottomAnchor, constant: 32),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            subtitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            subtitleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            pageControl.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 24),
            pageControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            nextOnboarding.heightAnchor.constraint(equalToConstant: 56),
            nextOnboarding.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            nextOnboarding.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            nextOnboarding.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -48)
        ])
    }
}
