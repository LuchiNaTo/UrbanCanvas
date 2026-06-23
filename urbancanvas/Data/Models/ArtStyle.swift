//
//  TypeOeuvre.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//

import Foundation

enum ArtStyle: String, CaseIterable, Identifiable, Codable {
    case invaders = "Invaders"
    case mosaique = "Mosaïque"
    case mural = "Mural"
    case stencil = "Stencil"
    case calligraphie = "Calligraphie"
    case harlftone = "Harlftone"
    
    var id: String { rawValue }
}
