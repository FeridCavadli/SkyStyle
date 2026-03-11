//
//  RecommendationCell.swift
//  SkyStyle
//
//  Created by Ferid on 02.03.26.
//

import UIKit

final class RecommendationCell: UICollectionViewCell {

    static let identifier = "RecommendationCell"

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "OUTFIT RECOMMENDATION"
        label.font = .systemFont(ofSize: 14, weight: .medium)
        label.textColor = .white.withAlphaComponent(0.9)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let mainLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 14)
        label.textColor = .white.withAlphaComponent(0.9)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)

        layer.cornerRadius = 24
        layer.borderWidth = 1
        layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        backgroundColor = .white.withAlphaComponent(0.15)
        contentView.addSubview(titleLabel)
        contentView.addSubview(mainLabel)
        contentView.addSubview(descriptionLabel)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),

            mainLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            mainLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),

            descriptionLabel.topAnchor.constraint(equalTo: mainLabel.bottomAnchor, constant: 8),
            descriptionLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            descriptionLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            descriptionLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20)
        ])
    }

    func configure(title: String) {
        mainLabel.text = title
        descriptionLabel.text = "Perfect for a sunny walk. Grab a light jacket for the evening breeze."
    }

    required init?(coder: NSCoder) { fatalError() }
}
