//
//  SignInViewController.swift
//  SkyStyle
//
//  Created by Ferid on 01.03.26.
//

import UIKit

class SignInViewController: BaseController {

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    private let toSignUpStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 3
        stack.alignment = .center
        stack.distribution = .fill
        return stack
    }()

    private let logoView: UIView = {
        let view = UIView()
        view.tintColor = .white
//        view.backgroundColor = UIColor(hex: "#3B82F6")
        view.layer.cornerRadius = 24
        view.contentMode = .center
        return view
    }()

    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "cloud")
        imageView.tintColor = .blue
        imageView.backgroundColor = UIColor(hex: "#3B82F6")
        imageView.layer.cornerRadius = 24
        imageView.contentMode = .center
        return imageView
    }()

    private let skyStyleLabel: UILabel = {
        let label = UILabel()
        label.text = "Sky Style"
        label.textColor = .blue
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.textAlignment = .center
        return label
    }()

    private let headlineLabel: UILabel = {
        let label = UILabel()
        label.text = "Welcome Back"
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textAlignment = .center
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Login to see your daily outfit suggestions based on your local weather."
        label.font = .systemFont(ofSize: 16)
        label.textColor = .darkGray
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let emailField = UITextField.makeTextField(placeholder: "name@example.com")
    private let passwordField = UITextField.makeTextField(
        placeholder: "Enter your password",
        isSecure: true
    )
    private let emailLabel: UILabel = {
        let label = UILabel()
        label.text = "Email adress"
        label.font = .systemFont(ofSize: 14)
        label.textAlignment = .left
        label.textColor = .black
        return label
    }()
    private let passwordLabel: UILabel = {
        let label = UILabel()
        label.text = "Password"
        label.font = .systemFont(ofSize: 14)
        label.textAlignment = .left
        label.textColor = .black
        return label
    }()

    private let signInButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Sign In", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor(hex: "#3B82F6")
        button.layer.cornerRadius = 25
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        return button
    }()

    private let signInLabel: UILabel = {
        let label = UILabel()
        label.text = "Dont have an account?"
        label.font = .systemFont(ofSize: 14)
        label.textAlignment = .center
        label.textColor = .darkGray
        return label
    }()

    private let toSignUpButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitleColor(.blue, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .semibold)
        let attributedString = NSAttributedString(
            string: "Sign Up",
            attributes: [
                .underlineStyle: NSUnderlineStyle.single.rawValue,
                .foregroundColor: UIColor.systemBlue
            ]
        )
        button.setAttributedTitle(attributedString, for: .normal)
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(hex: "#F3F6FA")

    }

    override func configureUI() {

        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        [
            logoView, skyStyleLabel,
            headlineLabel,subtitleLabel ,emailField, passwordField, emailLabel, passwordLabel, signInButton, toSignUpStack
        ].forEach {
            contentView.addSubview($0)
            $0.translatesAutoresizingMaskIntoConstraints = false
        }

        logoView.addSubview(logoImageView)
        logoImageView.translatesAutoresizingMaskIntoConstraints = false

        toSignUpStack.addArrangedSubview(signInLabel)
        toSignUpStack.addArrangedSubview(toSignUpButton)
        toSignUpStack.translatesAutoresizingMaskIntoConstraints = false
    }
    override func configureConstraints() {

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            scrollView.topAnchor
                .constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
        ])

        // MARK: - Logo Container (Top Blue Area)

        NSLayoutConstraint.activate([
            logoView.topAnchor.constraint(equalTo: contentView.topAnchor),
            logoView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            logoView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            logoView.heightAnchor.constraint(equalToConstant: 250),
        ])

        logoView.backgroundColor = UIColor(hex: "#DCEAFE")
        logoView.layer.cornerRadius = 32
        logoView.layer.maskedCorners = [.layerMinXMaxYCorner,
                                        .layerMaxXMaxYCorner]

        NSLayoutConstraint.activate([
            logoImageView.centerXAnchor.constraint(equalTo: logoView.centerXAnchor),
            logoImageView.centerYAnchor.constraint(equalTo: logoView.centerYAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 70),
            logoImageView.heightAnchor.constraint(equalToConstant: 70),
        ])

        // MARK: - SkyStyle Label

        NSLayoutConstraint.activate([
            skyStyleLabel.topAnchor.constraint(equalTo: logoView.bottomAnchor, constant: 20),
            skyStyleLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
        ])

        // MARK: - Headline

        NSLayoutConstraint.activate([
            headlineLabel.topAnchor.constraint(equalTo: skyStyleLabel.bottomAnchor, constant: 20),
            headlineLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            headlineLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -24),
        ])

        // MARK: - Subtitle

        NSLayoutConstraint.activate([
            subtitleLabel.topAnchor.constraint(equalTo: headlineLabel.bottomAnchor, constant: 12),
            subtitleLabel.leadingAnchor.constraint(equalTo: headlineLabel.leadingAnchor),
            subtitleLabel.trailingAnchor.constraint(equalTo: headlineLabel.trailingAnchor),
        ])

        // MARK: - Email Label

        NSLayoutConstraint.activate([
            emailLabel.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 30),
            emailLabel.leadingAnchor.constraint(equalTo: subtitleLabel.leadingAnchor),
        ])

        // MARK: - Email Field

        NSLayoutConstraint.activate([
            emailField.topAnchor.constraint(equalTo: emailLabel.bottomAnchor, constant: 8),
            emailField.leadingAnchor.constraint(equalTo: subtitleLabel.leadingAnchor),
            emailField.trailingAnchor.constraint(equalTo: subtitleLabel.trailingAnchor),
            emailField.heightAnchor.constraint(equalToConstant: 55),
        ])

        // MARK: - Password Label

        NSLayoutConstraint.activate([
            passwordLabel.topAnchor.constraint(equalTo: emailField.bottomAnchor, constant: 20),
            passwordLabel.leadingAnchor.constraint(equalTo: subtitleLabel.leadingAnchor),
        ])

        // MARK: - Password Field

        NSLayoutConstraint.activate([
            passwordField.topAnchor.constraint(equalTo: passwordLabel.bottomAnchor, constant: 8),
            passwordField.leadingAnchor.constraint(equalTo: subtitleLabel.leadingAnchor),
            passwordField.trailingAnchor.constraint(equalTo: subtitleLabel.trailingAnchor),
            passwordField.heightAnchor.constraint(equalToConstant: 55),
        ])

        // MARK: - Sign In Button

        NSLayoutConstraint.activate([
            signInButton.topAnchor.constraint(equalTo: passwordField.bottomAnchor, constant: 30),
            signInButton.leadingAnchor.constraint(equalTo: subtitleLabel.leadingAnchor),
            signInButton.trailingAnchor.constraint(equalTo: subtitleLabel.trailingAnchor),
            signInButton.heightAnchor.constraint(equalToConstant: 55),
        ])

        // MARK: - Bottom Text

        NSLayoutConstraint.activate([
            toSignUpStack.topAnchor
                .constraint(equalTo: signInButton.bottomAnchor, constant: 10),
            toSignUpStack.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            toSignUpStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40)
        ])
    }
}
