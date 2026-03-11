//
//  FiveDaysForecastCell.swift
//  SkyStyle
//
//  Created by Ferid on 08.03.26.
//

import UIKit

class FiveDaysForecastCell: UICollectionViewCell {

    static let identifier = "FiveDaysForecastCell"

    let weatherConditionView: UIView = {
        let v = UIView()
        v.translatesAutoresizingMaskIntoConstraints = false
        v.layer.cornerRadius = 10
        v.backgroundColor = UIColor.white.withAlphaComponent(0.15)
        return v
    }()
    let weatherConditionImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()

    private let weekDay: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .semibold)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    private let weatherConditionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .regular)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let temperature: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 16, weight: .medium)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        layer.borderWidth = 1
        layer.borderColor = UIColor.white.withAlphaComponent(0.2).cgColor
        backgroundColor = .darkSlate
        layer.cornerRadius = 12
        configConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func configureCell(model: DailyForecast) {
        weatherConditionImage.image = UIImage(systemName: icon(condition: model.condition))
        weekDay.text = model.weekday
        weatherConditionLabel.text = model.condition
        temperature.text = "\(model.minTemp)°" + " / " + "\(model.maxTemp)°"
    }
    private func configConstraints() {

        contentView.addSubview(weatherConditionView)
        weatherConditionView.addSubview(weatherConditionImage)
        contentView.addSubview(weekDay)
        contentView.addSubview(weatherConditionLabel)
        contentView.addSubview(temperature)

        NSLayoutConstraint.activate([

            // icon container
            weatherConditionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            weatherConditionView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            weatherConditionView.widthAnchor.constraint(equalToConstant: 40),
            weatherConditionView.heightAnchor.constraint(equalToConstant: 40),

            // icon image
            weatherConditionImage.centerXAnchor.constraint(equalTo: weatherConditionView.centerXAnchor),
            weatherConditionImage.centerYAnchor.constraint(equalTo: weatherConditionView.centerYAnchor),
            weatherConditionImage.widthAnchor.constraint(equalToConstant: 24),
            weatherConditionImage.heightAnchor.constraint(equalToConstant: 24),

            // week day
            weekDay.leadingAnchor.constraint(equalTo: weatherConditionView.trailingAnchor, constant: 12),
            weekDay.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 12),

            // condition label
            weatherConditionLabel.leadingAnchor.constraint(equalTo: weekDay.leadingAnchor),
            weatherConditionLabel.topAnchor.constraint(equalTo: weekDay.bottomAnchor, constant: 2),
            weatherConditionLabel.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -12),

            // temperature
            temperature.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            temperature.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),

            // prevent overlap
            weatherConditionLabel.trailingAnchor.constraint(lessThanOrEqualTo: temperature.leadingAnchor, constant: -8)
        ])
    }
}

extension FiveDaysForecastCell {
    func icon(condition: String) -> String {

        switch condition.lowercased() {
        case "clear":
            return "sun.max.fill"

        case "clouds":
            return "cloud.sun.fill"

        case "rain":
            return "cloud.rain.fill"

        case "drizzle":
            return "cloud.drizzle.fill"

        case "thunderstorm":
            return "cloud.bolt.rain.fill"

        case "snow":
            return "snow"

        case "mist", "fog", "haze", "smoke", "dust", "sand", "ash":
            return "cloud.fog.fill"

        case "squall", "tornado":
            return "tornado"

        default:
            return "cloud"
        }
    }

}
