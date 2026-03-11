//
//  FiveDayForecastManager.swift
//  SkyStyle
//
//  Created by Ferid on 07.03.26.
//

import Foundation

class FiveDayForecastManager: FiveDayForecastUseCase {
    let core = CoreNetworking()

    func getFiveDaysForecastData(
        lat: Double,
        lon: Double,
        completion: @escaping (FiveDayForecastModel?, String?) -> Void
    ) {
        core.request(
            url: NetworkingHelper.shared.fullURL(
                endpoint: HomeEndpoint.weatherForecastLotAndLon(
                    "\(lat)",
                    "\(lon)").endpoint
            ),
            completion: completion
        )
    }
}
