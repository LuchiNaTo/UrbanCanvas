//
//  Auteurs+View.swift
//  urbancanvas
//
//  Created by Apprenant154 on 24/06/2026.
//

import SwiftUI

struct Auteurs_View: View {
    
    let columns = [
        GridItem(.flexible(), spacing: 21),
        GridItem(.flexible())
    ]
    
    let auteurs: [Auteur]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 20) {
                ForEach(auteurs) { auteur in
                    CarteAuteur(auteur: auteur)
                }
            }
            .padding(.horizontal)
        }
        .background(.bgGray)
    }
}

#Preview {
    Auteurs_View(auteurs: MockData.auteurs)
}
