//
//  Oeuvre.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//

import Foundation
import MapKit

struct Oeuvre: Identifiable, Hashable, Codable {
    let id: String
    let nom: String
    let description: String
    let imageName: String
    let type: ArtStyle
    let condition: String
    let date: Date
    let auteurID: String
    let localisation: Localisation
    var estDecouverte: Bool = false
}
