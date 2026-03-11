//
//  LocationService.swift
//  SkyStyle
//
//  Created by Ferid on 03.03.26.
//

import Foundation
import CoreLocation

final class LocationService: NSObject {

    private let manager = CLLocationManager()
    private var completion: ((Result<CLLocationCoordinate2D, Error>) -> Void)?

    override init() {
        super.init()
        manager.delegate = self
    }

    func requestLocation(completion: @escaping (Result<CLLocationCoordinate2D, Error>) -> Void) {
        self.completion = completion
        manager.requestWhenInUseAuthorization()
        manager.requestLocation()
    }
}

extension LocationService: CLLocationManagerDelegate {

    func locationManager(_ manager: CLLocationManager,
                         didUpdateLocations locations: [CLLocation]) {

        guard let coordinate = locations.last?.coordinate else { return }
        completion?(.success(coordinate))
        completion = nil
    }

    func locationManager(_ manager: CLLocationManager,
                         didFailWithError error: Error) {

        completion?(.failure(error))
        completion = nil
    }
}
