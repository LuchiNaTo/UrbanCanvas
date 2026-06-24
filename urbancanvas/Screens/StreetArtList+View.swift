//
//  StreetArtList+View.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//

import SwiftUI

struct StreetArtList_View: View {
    let oeuvres : [Oeuvre]
    
    @Binding var selectedFilter: ArtFilter
    @Binding var isFilterPresented: Bool
    
    private var filtres: [ArtFilter] {
        [.tous] + ArtStyle.allCases.map { .style($0) }
    }
    
    private var oeuvresFiltrees: [Oeuvre] {
        switch selectedFilter {
        case .tous:
            return oeuvres
        case .style(let style):
            return oeuvres.filter { $0.type == style }
        }
    }
    
    var body: some View {
        List {
            ForEach(oeuvresFiltrees) { oeuvre in
                NavigationLink(value: oeuvre) {
                    LigneListe(oeuvre)
                }
            }
            .alignmentGuide(.listRowSeparatorLeading) { _ in
                return 0
            }
            
        }
    }
}

#Preview {
    NavigationStack {
        StreetArtList_View(oeuvres: MockData.oeuvres, selectedFilter: .constant(.style(.mural)), isFilterPresented: .constant(false))
    }
}
