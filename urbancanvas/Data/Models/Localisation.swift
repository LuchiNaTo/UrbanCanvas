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
    let codePostal: String
    let ville: String
    let latitude: Double
    let longitude: Double
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    var adresseComplete: String {
        "\(adresse), \(codePostal) \(ville)"
    }
    
    var coordonneesTexte: String {
        "(Latitude: \(latitude), Longitude: \(longitude))"
    }
}

