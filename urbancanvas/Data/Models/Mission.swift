//
//  Mission.swift
//  urbancanvas
//
//  Created by Apprenant154 on 24/06/2026.
//

import Foundation

struct Mission: Identifiable, Hashable, Codable {
    let id: UUID
    let nom: String
    let description: String
    var oeuvreIDs: [String]
    
    init(
        id: UUID = UUID(),
        nom: String = "Mission de découverte",
        description: String = "Découvrez une sélection d'œuvres urbaines proposées automatiquement.",
        oeuvreIDs: [String] = []
    ) {
        self.id = id
        self.nom = nom
        self.description = description
        self.oeuvreIDs = oeuvreIDs
    }
}
