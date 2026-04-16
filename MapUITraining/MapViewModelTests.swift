//
//  MapViewModelTests.swift
//  MapUITraining
//
//  Created by EFABRO on 4/16/26.
//
import XCTest
import MapKit
import CoreLocation
@testable import MapUITraining

class MapViewModelTests: XCTestCase {
    var sut: MapViewModel!
    
    override func setUp() {
        super.setUp()
        sut = MapViewModel()
    }
    
    override func tearDown() {
        sut = nil
        super.tearDown()
    }
    
    func testHandleLocationUpdate() {
        let testLocation = CLLocation(latitude: 14.865242589402017, longitude: 120.79022295950556)
        let expectation = self.expectation(description: "Location closure should fire")
        
        sut.onLocationUpdate = { location in
            XCTAssertEqual(location.coordinate.latitude, testLocation.coordinate.latitude)
            XCTAssertEqual(location.coordinate.longitude, testLocation.coordinate.longitude)
            expectation.fulfill()
        }
        
        sut.handleLocationUpdate([testLocation])
        waitForExpectations(timeout: 1, handler: nil)
    }
}

