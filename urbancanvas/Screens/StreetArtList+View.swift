//
//  StreetArtList+View.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//

import SwiftUI

struct StreetArtList_View: View {
    let oeuvres : [Oeuvre]
    var body: some View {
        List {
            ForEach(oeuvres) { oeuvre in
                NavigationLink(value: oeuvre) {
                    LigneListe(oeuvre)
                }
            }
            .alignmentGuide(.listRowSeparatorLeading) { _ in
                return 0
            }
            
        }
        .navigationTitle("Liste des Street arts")
        .navigationDestination(for: Oeuvre.self) { oeuvre in
            OeuvreDetaille_View(oeuvre: oeuvre)
        }
    }
    
    init(_ oeuvres: [Oeuvre]) {
        self.oeuvres = oeuvres
    }
}

#Preview {
    NavigationStack {
        StreetArtList_View(MockData.oeuvres)
    }
}
