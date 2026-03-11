//
//  PermitLocationVM.swift
//  SkyStyle
//
//  Created by Ferid on 03.03.26.
//

import Foundation

class PermitLocationVM {
    private let locationService = LocationService()

    
    var onLocationRecieved: ((Double, Double) -> Void)?
    var success: (() -> Void)?
    var failure: ((String) -> Void)?

    func getLocation() {
        locationService.requestLocation { result in
            switch result {
            case .success(let coordinate):
                self.success?()
                self.onLocationRecieved?(
                    coordinate.latitude,
                    coordinate.longitude
                )
                print("lat: \(coordinate.latitude)")
                print("long: \(coordinate.longitude)")
            case .failure(let error):
                self.failure?("Error: \(error.localizedDescription)")
            }
        }
    }

}

