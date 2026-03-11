//
//  HomeEndpoint.swift
//  SkyStyle
//
//  Created by Ferid on 04.03.26.
//

import Foundation


enum HomeEndpoint {
    case weatherForecastLotAndLon(String, String)
    case weatherForecastWithQ(String, String)
    case currentWeather(String, String)


    var endpoint: String {
        switch self {
        case .weatherForecastLotAndLon(let lat, let lon):
            return "forecast?lat=\(lat)&lon=\(lon)&appid=\(NetworkingHelper.shared.token)&units=metric"
        case .weatherForecastWithQ(let city, let units):
            return "forecast?q=\(city)&appid=\(NetworkingHelper.shared.token)&units=\(units)"
        case .currentWeather(let lat, let lon):
            return "weather?lat=\(lat)&lon=\(lon)&appid=\(NetworkingHelper.shared.token)&units=metric"
        }
    }
}
