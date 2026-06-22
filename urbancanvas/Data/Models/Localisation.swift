//
//  Localisation.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//

import Foundation
import MapKit

struct Localisation: Hashable, Codable {
    let adresse: String
    let ville: String
    let latitude: Double
    let longitude: Double

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
