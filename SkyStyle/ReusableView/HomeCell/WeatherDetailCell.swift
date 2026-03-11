//
//  WeatherDetailCell.swift
//  SkyStyle
//
//  Created by Ferid on 02.03.26.
//

import UIKit

final class WeatherDetailCell: UICollectionViewCell {

    static let identifier = "WeatherDetailCell"

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12, weight: .semibold)
        label.textColor = .white.withAlphaComponent(0.9)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let valueLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 10)
        label.numberOfLines = 0
        label.textColor = .white.withAlphaComponent(0.8)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        configureCell()
        configureConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configureCell() {
        layer.borderWidth = 1
        layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        layer.cornerRadius = 24
        backgroundColor = .white.withAlphaComponent(0.15)
        contentView.addSubview(titleLabel)
        contentView.addSubview(valueLabel)
        contentView.addSubview(subtitleLabel)
    }

    func configureConstraints() {
        NSLayoutConstraint.activate(
[
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),

            valueLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            valueLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            valueLabel.trailingAnchor
                .constraint(equalTo: titleLabel.trailingAnchor),

            subtitleLabel.topAnchor.constraint(equalTo: valueLabel.bottomAnchor),
            subtitleLabel.leadingAnchor.constraint(equalTo: titleLabel.leadingAnchor),
            subtitleLabel.trailingAnchor
                .constraint(equalTo: titleLabel.trailingAnchor),
            subtitleLabel.bottomAnchor
                .constraint(
                    greaterThanOrEqualTo: contentView.bottomAnchor,
                    constant:  -16
                )
        ])
    }

    func configure(model: CurrentWeatherModel,
                   type: WeatherDetailCellType) {
        switch type {
        case .humidity:
            let humidity = model.main?.humidity ?? 0
            titleLabel.text = "Humidity"
            valueLabel.text = "\(humidity)%"
            subtitleLabel.text = getHumiditySubtitle(humidity: humidity)
        case .wind:
            let windSpeed = model.wind?.speed ?? 0
            titleLabel.text = "Wind"
            valueLabel.text = "\(windSpeed) m/s"
            subtitleLabel.text = getWindSubtitle(speed: windSpeed)
        case .feelsLike:
            let temp = model.main?.temp ?? 0
            let feelsLike = model.main?.feelsLike ?? 0
            titleLabel.text = "Feels like"
            valueLabel.text = "\(feelsLike)°C"
            subtitleLabel.text = getfeelsLikeSubtitle(
                temp: temp,
                feelsLike: feelsLike)
        case .pressure:
            let pressure = model.main?.pressure ?? 0
            titleLabel.text = "Pressure"
            valueLabel.text = "\(pressure) hPa"
            subtitleLabel.text = getPressureSubtitle(pressure: pressure)
        }
    }
}


extension WeatherDetailCell {

    func getHumiditySubtitle(humidity: Int) -> String {
        switch humidity {
        case 0...30:
            return "Dry air"
        case 31...60:
            return "Normal humidity"
        case 61...80:
            return "Humid"
        default:
            return "Very humid"
        }
    }

    func getWindSubtitle(speed: Double) -> String {
        switch speed {
        case 0..<5:
            return "Calm wind"
        case 5..<10:
            return "Light breeze"
        case 10..<16:
            return "Moderate wind"
        case 16..<22:
            return "Strong wind"
        default:
            return "Very strong wind"
        }
    }

    func getfeelsLikeSubtitle(temp: Double, feelsLike: Double) -> String {
        switch (temp, feelsLike) {
        case let (x, y) where x == y:
            return "Same as current temperature"
        case let (x, y) where x > y:
            return "Feels warmer than actual temperature"
        case let (x, y) where x < y:
            return "Feels colder than actual temperature"
        default:
            return "Unknown"
        }
    }

    func getPressureSubtitle(pressure: Int) -> String {
        switch pressure {
        case ..<1000:
            return "Low pressure"
        case 1000...1020:
            return "Normal pressure"
        default:
            return "High pressure"
        }
    }

}
