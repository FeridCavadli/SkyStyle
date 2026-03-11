//
//  HomeUseCAse.swift
//  SkyStyle
//
//  Created by Ferid on 07.03.26.
//

import Foundation

protocol HomeUseCase {
    func getFiveDaysForecastData(
        url: String,
        completion: @escaping (FiveDayForecastModel?, String?) -> Void
    )

    func getCurrentWeatherData(lat: Double, lon: Double,
        completion: @escaping (CurrentWeatherModel?, String?) -> Void
    ) 
}
