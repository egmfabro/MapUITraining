//
//  MapViewModel.swift
//  MapUITraining
//
//  Created by EFABRO on 4/16/26.
//
import Foundation
import CoreLocation

class MapViewModel {
    var onLocationUpdate: ((CLLocation) -> Void)?
    
    func handleLocationUpdate(_ locations: [CLLocation]) {
        guard let location = locations.first else { return }
        onLocationUpdate?(location)
    }
}
