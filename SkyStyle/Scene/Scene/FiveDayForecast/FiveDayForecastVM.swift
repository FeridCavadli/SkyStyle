//
//  File.swift
//  SkyStyle
//
//  Created by Ferid on 07.03.26.
//

import Foundation

struct DailyForecast {
    let weekday: String
    let condition: String
    let minTemp: Double
    let maxTemp: Double
}

class FiveDayForecastVM {
    let manager = FiveDayForecastManager()

    var dailyForecast: [DailyForecast] = []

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

    func forecastWeatherRequest() {
        guard let lat = lat,
              let lon = lon else { return }
        manager.getFiveDaysForecastData(lat: lat, lon: lon) { data, error in
            if let error = error {
                self.failure?("\(error)")
                print(error)
            } else if let data = data {
                self.success?()
                self.parseForecast(response: data)
//                self.forecastItem = data
            }
        }
    }


    func parseForecast(response: FiveDayForecastModel) {
        guard let list = response.list else { return }
        dailyForecast = groupForecastByDay(list: list)
    }



    func groupForecastByDay(list: [ForecastItem]) -> [DailyForecast] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: list) { item -> Date in
            let date = Date(timeIntervalSince1970: TimeInterval(item.dt ?? 0))
            return calendar.startOfDay(for: date)
        }

        var result: [DailyForecast] = []

        for (date, items) in grouped {

            let temps = items.compactMap { $0.main?.temp }

            guard let minTemp = temps.min(),
                  let maxTemp = temps.max() else { continue }

            let condition = items.first?.weather?.first?.main ?? ""

            let formatter = DateFormatter()
            formatter.dateFormat = "EEEE"

            let weekday = formatter.string(from: date)

            result.append(
                DailyForecast(
                    weekday: weekday,
                    condition: condition,
                    minTemp: minTemp,
                    maxTemp: maxTemp
                )
            )
        }

        

        return result.sorted { $0.weekday < $1.weekday }.prefix(5).map { $0 }
    }
}
