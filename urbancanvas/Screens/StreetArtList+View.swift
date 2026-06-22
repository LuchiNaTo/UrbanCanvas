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
            
        }
        .navigationTitle("Liste des Street arts")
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
