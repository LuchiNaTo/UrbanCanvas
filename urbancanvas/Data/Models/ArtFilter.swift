//
//  ArtFilter.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//


enum ArtFilter: Identifiable, Equatable {
    case tous
    case style(ArtStyle)

    var id: String {
        switch self {
        case .tous:
            return "Tous"
        case .style(let style):
            return style.rawValue
        }
    }

    var titre: String {
        switch self {
        case .tous:
            return "Tous"
        case .style(let style):
            return style.rawValue
        }
    }
}