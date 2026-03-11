//
//  CurrentWeatherModel.swift
//  SkyStyle
//
//  Created by Ferid on 05.03.26.
//

import Foundation

// MARK: - CurrentWeatherModel
struct CurrentWeatherModel: Codable {
    let coord: Coord?
    let weather: [Weather]?
    let base: String?
    let main: CurrentMain?
    let visibility: Int?
    let wind: Wind?
    let clouds: Clouds?
    let dt: Int?
    let sys: CurrentWeatherSys?
    let timezone, id: Int?
    let name: String?
    let cod: Int?
}

// MARK: - Clouds
//struct Clouds: Codable {
//    let all: Int?
//}
//
//// MARK: - Coord
//struct Coord: Codable {
//    let lon, lat: Double?
//}

// MARK: - Main
struct CurrentMain: Codable {
    let temp, feelsLike, tempMin, tempMax: Double?
    let pressure, humidity, seaLevel, grndLevel: Int?

    enum CodingKeys: String, CodingKey {
        case temp
        case feelsLike = "feels_like"
        case tempMin = "temp_min"
        case tempMax = "temp_max"
        case pressure, humidity
        case seaLevel = "sea_level"
        case grndLevel = "grnd_level"
    }
}

// MARK: - Sys
struct CurrentWeatherSys: Codable {
    let type, id: Int?
    let country: String?
    let sunrise, sunset: Int?
}

// MARK: - Weather
//struct Weather: Codable {
//    let id: Int?
//    let main, description, icon: String?
//}
//
//// MARK: - Wind
//struct Wind: Codable {
//    let speed: Double?
//    let deg: Int?
//}
