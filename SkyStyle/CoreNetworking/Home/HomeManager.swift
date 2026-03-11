//
//  HomeManager.swift
//  SkyStyle
//
//  Created by Ferid on 05.03.26.
//

import Foundation

class HomeManager: HomeUseCase {
    let manager = CoreNetworking()

    func getFiveDaysForecastData(
        url: String,
        completion: @escaping (FiveDayForecastModel?, String?) -> Void
    ) {
        manager.request(url: url, completion: completion)
    }

    func getCurrentWeatherData(lat: Double, lon: Double,
                               completion: @escaping (CurrentWeatherModel?, String?) -> Void
    ) {
        manager.request(url: NetworkingHelper.shared.fullURL(
            endpoint: HomeEndpoint.currentWeather(
                "\(lat)",
                "\(lon)").endpoint
        ), completion: completion)

    }
}
