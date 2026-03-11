//
//  FiveDayForecastUseCase.swift
//  SkyStyle
//
//  Created by Ferid on 07.03.26.
//

import Foundation

protocol FiveDayForecastUseCase {
    func getFiveDaysForecastData(
        lat: Double, lon: Double,
        completion: @escaping (FiveDayForecastModel?, String?) -> Void
    )
}
