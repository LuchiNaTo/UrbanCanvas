//
//  Auteur.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//

import Foundation

struct Auteur: Identifiable, Hashable, Codable {
    let id: String
    let nom: String
    let age: Int?
    let origines: String
    let styleDePredilection: String
    let imageName: String?
    let siteWeb: String?
    
    // Propriété calculée si l'âge a été renseigné ou non
    var ageAffiche: String {
        if let age {
            return "\(age) ans"
        } else {
            return "NC"
        }
    }
}
