//
//  TemperatureCell.swift
//  SkyStyle
//
//  Created by Ferid on 02.03.26.
//

import UIKit

final class TemperatureCell: UICollectionViewCell {

    static let identifier = "TemperatureCell"

    private let tempLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 120, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let conditionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let rangeLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .white.withAlphaComponent(0.8)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)

        
        
        contentView.addSubview(tempLabel)
        contentView.addSubview(conditionLabel)
        contentView.addSubview(rangeLabel)

        NSLayoutConstraint.activate([
            tempLabel.topAnchor
                .constraint(equalTo: contentView.topAnchor, constant: 38),
            tempLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

            conditionLabel.topAnchor.constraint(equalTo: tempLabel.bottomAnchor, constant: 8),
            conditionLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),

            rangeLabel.topAnchor.constraint(equalTo: conditionLabel.bottomAnchor),
            rangeLabel.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            rangeLabel.bottomAnchor
                .constraint(equalTo: contentView.bottomAnchor, constant: -28)
        ])
    }

    func configure(model: CurrentWeatherModel) {
        guard let celsie = model.main?.temp else { return }
//        let celsie = kelvin -  273.15

        tempLabel.text = "\(Int(celsie))°"
        conditionLabel.text = "Weather Condition: \(model.weather?.first?.main ?? "")"
        rangeLabel.text = "H: \(model.main?.tempMax ?? 0) L: \(model.main?.tempMin ?? 0)"
    }

    required init?(coder: NSCoder) { fatalError() }
}
