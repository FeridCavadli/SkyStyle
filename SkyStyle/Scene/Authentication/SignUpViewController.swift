//
//  SignUpViewController.swift
//  SkyStyle
//
//  Created by Ferid on 28.02.26.
//
//
import UIKit

final class SignUpViewController: BaseController {

    private let scrollView = UIScrollView()
    private let contentView = UIView()

//    private let titleLabel: UILabel = {
//        let label = UILabel()
//        label.text = "Sign Up"
//        label.font = .systemFont(ofSize: 20, weight: .semibold)
//        label.textAlignment = .center
//        return label
//    }()

    private let toSignInStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 3
        stack.alignment = .center
        stack.distribution = .fill
        return stack
    }()

    private let logoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(systemName: "cloud.fill")
        imageView.tintColor = .white
        imageView.backgroundColor = UIColor(hex: "#3B82F6")
        imageView.layer.cornerRadius = 24
        imageView.contentMode = .center
        return imageView
    }()

    private let headlineLabel: UILabel = {
        let label = UILabel()
        label.text = "Join SkyStyle"
        label.font = .systemFont(ofSize: 28, weight: .bold)
        label.textAlignment = .center
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Personalized outfit suggestions\nbased on your local weather."
        label.font = .systemFont(ofSize: 16)
        label.textColor = .darkGray
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let cardView: UIView = {
        let view = UIView()
        view.backgroundColor = .white
        view.layer.cornerRadius = 20
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.05
        view.layer.shadowRadius = 10
        view.layer.shadowOffset = CGSize(width: 0, height: 5)
        return view
    }()

    private let fullNameField = UITextField.makeTextField(placeholder: "John Doe")
    private let emailField = UITextField.makeTextField(placeholder: "name@example.com")
    private let passwordField = UITextField.makeTextField(placeholder: "Min. 8 characters", isSecure: true)
    private let confirmPasswordField = UITextField.makeTextField(placeholder: "Repeat password", isSecure: true)

    private let createButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Create Account", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = UIColor(hex: "#3B82F6")
        button.layer.cornerRadius = 25
        button.titleLabel?.font = .systemFont(ofSize: 18, weight: .semibold)
        return button
    }()

    private let termsLabel: UILabel = {
        let label = UILabel()
        label.text = "By signing up, you agree to our Terms and Privacy Policy"
        label.font = .systemFont(ofSize: 13)
        label.textColor = .darkGray
        label.textAlignment = .center
        label.numberOfLines = 0
        return label
    }()

    private let alreadyHaveAccountLabel: UILabel = {
        let label = UILabel()
        label.text = "Already have an account?"
        label.font = .systemFont(ofSize: 15)
        label.textColor = .darkGray
        return label
    }()

    private let loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitleColor(UIColor(hex: "#3B82F6"), for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 15, weight: .semibold)
        let attributedString = NSAttributedString(
            string: "Login",
            attributes: [
                .underlineStyle: NSUnderlineStyle.single.rawValue,
                .foregroundColor: UIColor.systemBlue
            ]
        )
        button.setAttributedTitle(attributedString, for: .normal)
        return button
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationItem.title = "Sign Up"
        view.backgroundColor = UIColor(hex: "#F3F6FA")
        loginButton
            .addTarget(
                self,
                action: #selector(handleLogin),
                for: .touchUpInside
            )
    }
    @objc func handleLogin() {
        present(SignInViewController(), animated: true)
    }
    override func configureUI() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)

        [
//            titleLabel,
            logoImageView,
            headlineLabel,
            subtitleLabel,
            cardView,
            termsLabel,
            toSignInStack
        ].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }

        [fullNameField, emailField, passwordField, confirmPasswordField, createButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            cardView.addSubview($0)
        }

        toSignInStack.addArrangedSubview(alreadyHaveAccountLabel)
        toSignInStack.addArrangedSubview(loginButton)
        toSignInStack.translatesAutoresizingMaskIntoConstraints = false
    }

    override func configureConstraints() {

        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
        ])

        NSLayoutConstraint.activate([


//            titleLabel.centerYAnchor.constraint(equalTo: con.centerYAnchor),
//            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 40),
//            titleLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

            logoImageView.topAnchor
                .constraint(equalTo: contentView.topAnchor, constant: 32),
            logoImageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 100),
            logoImageView.heightAnchor.constraint(equalToConstant: 100),

            headlineLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 24),
            headlineLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

            subtitleLabel.topAnchor.constraint(equalTo: headlineLabel.bottomAnchor, constant: 12),
            subtitleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 32),
            subtitleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -32),

            cardView.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 30),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            fullNameField.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 24),
            fullNameField.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 16),
            fullNameField.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),
            fullNameField.heightAnchor.constraint(equalToConstant: 50),

            emailField.topAnchor.constraint(equalTo: fullNameField.bottomAnchor, constant: 16),
            emailField.leadingAnchor.constraint(equalTo: fullNameField.leadingAnchor),
            emailField.trailingAnchor.constraint(equalTo: fullNameField.trailingAnchor),
            emailField.heightAnchor.constraint(equalToConstant: 50),

            passwordField.topAnchor.constraint(equalTo: emailField.bottomAnchor, constant: 16),
            passwordField.leadingAnchor.constraint(equalTo: fullNameField.leadingAnchor),
            passwordField.trailingAnchor.constraint(equalTo: fullNameField.trailingAnchor),
            passwordField.heightAnchor.constraint(equalToConstant: 50),

            confirmPasswordField.topAnchor.constraint(equalTo: passwordField.bottomAnchor, constant: 16),
            confirmPasswordField.leadingAnchor.constraint(equalTo: fullNameField.leadingAnchor),
            confirmPasswordField.trailingAnchor.constraint(equalTo: fullNameField.trailingAnchor),
            confirmPasswordField.heightAnchor.constraint(equalToConstant: 50),

            createButton.topAnchor.constraint(equalTo: confirmPasswordField.bottomAnchor, constant: 24),
            createButton.leadingAnchor.constraint(equalTo: fullNameField.leadingAnchor),
            createButton.trailingAnchor.constraint(equalTo: fullNameField.trailingAnchor),
            createButton.heightAnchor.constraint(equalToConstant: 50),
            createButton.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -24),

            termsLabel.topAnchor.constraint(equalTo: cardView.bottomAnchor, constant: 20),
            termsLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 32),
            termsLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -32),

            toSignInStack.topAnchor
                .constraint(equalTo: termsLabel.bottomAnchor, constant: 24),
            toSignInStack.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            toSignInStack.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40)
        ])
    }
}

extension UITextField {

    static func makeTextField(placeholder: String, isSecure: Bool = false) -> UITextField {
        let textField = UITextField()
        textField.placeholder = placeholder
        textField.isSecureTextEntry = isSecure
        textField.backgroundColor = UIColor(white: 0.95, alpha: 1)
        textField.layer.cornerRadius = 12
        textField.setLeftPaddingPoints(12)
        return textField
    }

    func setLeftPaddingPoints(_ amount:CGFloat){
        let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: amount, height: 1))
        leftView = paddingView
        leftViewMode = .always
    }
}

extension UIColor {
    convenience init(hex: String) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)

        let r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let b = CGFloat(rgb & 0x0000FF) / 255.0

        self.init(red: r, green: g, blue: b, alpha: 1)
    }
}
