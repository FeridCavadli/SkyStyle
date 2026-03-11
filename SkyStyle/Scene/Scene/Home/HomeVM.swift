//
//  HomeVM.swift
//  SkyStyle
//
//  Created by Ferid on 28.02.26.
//

import Foundation

class HomeVM {
    let manager = HomeManager()

    var lat: Double?
    var lon: Double?

    var success: (() -> Void)?
    var failure: ((String) -> Void)?

    var forecastItem: FiveDayForecastModel?
    var currentWeatherData: CurrentWeatherModel?


    func fetchWeather(lat: Double, lon: Double) {
        self.lat = lat
        self.lon = lon
    }

    func currentWeatherRequest() {
        guard let lat = lat,
              let lon = lon else { return }
        manager.getCurrentWeatherData(lat: lat, lon: lon) { data, error in
            if let error = error {
                self.failure?("\(error)")
                print(error)
            } else if let data = data {
                self.success?()
                self.currentWeatherData = data
            }
        }
    }


    //    func fiveDayForecastRequest() {
    //        manager
    //            .getHomeData(
    //                url: NetworkingHelper.shared
    //                    .fullURL(
    //                        endpoint: HomeEndpoint
    //                            .weatherForecastLotAndLon(
    //                                "40.3777",
    //                                "49.892",
    //                                NetworkingHelper.shared
    //                                    .token).endpoint
    //                    )) { data, error in
    //                        if let error = error {
    //                            self.failure?("\(error)")
    //                            print(error)
    //                        } else if let data = data{
    //                            self.success?()
    //                            self.data = data
    //                        }
    //                    }
    //    }
}
