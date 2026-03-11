//
//  NetworkingHelper.swift
//  SkyStyle
//
//  Created by Ferid on 04.03.26.
//

import Foundation


class NetworkingHelper {
    static let shared = NetworkingHelper()

    private init() {}

    let token = "3945d4555929d6d0571302a77614f535"

    let baseURL = "https://api.openweathermap.org/data/"
    let version = "2.5/"

    func fullURL(endpoint: String) -> String {
        baseURL + version + endpoint
    }
}
