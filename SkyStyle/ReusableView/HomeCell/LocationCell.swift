//
//  LocationCell.swift
//  SkyStyle
//
//  Created by Ferid on 02.03.26.
//

import UIKit

final class LocationCell: UICollectionViewCell {

    static let identifier = "LocationCell"

    private let cityLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 30, weight: .bold)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let dateLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .white.withAlphaComponent(0.9)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
//        contentView.backgroundColor = .brown
        contentView.addSubview(cityLabel)
        contentView.addSubview(dateLabel)
        contentView.backgroundColor = .clear

        NSLayoutConstraint.activate([
            cityLabel.topAnchor
                .constraint(equalTo: contentView.topAnchor, constant: 12),
            cityLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 24),
            cityLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),

            dateLabel.topAnchor.constraint(equalTo: cityLabel.bottomAnchor),
            dateLabel.leadingAnchor.constraint(equalTo: cityLabel.leadingAnchor),
            dateLabel.bottomAnchor
                .constraint(equalTo: contentView.bottomAnchor, constant: -24)
        ])
    }

    func configure(model: CurrentWeatherModel) {

        var formattedDate: String {
            let formatter = DateFormatter()
            formatter.dateFormat = "EEEE, MMM d"
            let date = Date(timeIntervalSince1970: .init(model.dt ?? 0))
            return formatter.string(from: date)
        }
        cityLabel.text = model.name
//        dateLabel.text = formattedDate
        dateLabel.text = Date.convertDate(timeStamp: model.id ?? 0)
    }

    required init?(coder: NSCoder) { fatalError() }
}
