//
//  SheetOeuvre+View.swift
//  urbancanvas
//
//  Created by Apprenant154 on 23/06/2026.
//

import SwiftUI

struct SheetOeuvre_View: View {

    let oeuvre: Oeuvre
    
    @Environment(\.dismiss) var dismiss

    var auteurNom: String {
        MockData.auteur(for: oeuvre)?.nom ?? "Auteur inconnu"
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .center, spacing: 12) {

                Image(oeuvre.imageName)
                    .resizable()
                    .scaledToFit()
                    .clipped()
                    .clipShape(ConcentricRectangle(corners: .concentric))
                    .frame(maxHeight: 400)

                VStack(alignment: .leading, spacing: 20) {

                    Text(oeuvre.description)
                        .font(.footnote)
                        .lineSpacing(2)
                }
                .padding(.horizontal, 24)
            }
        }
        .background(Color.bgGray)
        .scrollIndicators(.hidden)
        .navigationTitle(oeuvre.nom)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            
            ToolbarItem(placement: .cancellationAction) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                }

            }
            
            ToolbarItem(placement: .primaryAction) {
                NavigationLink(value: oeuvre) {
                    Image(systemName: "arrow.forward")
                }
                .tint(.orangeSecondary)
                .buttonStyle(.borderedProminent)

            }
        }
        .navigationDestination(for: Oeuvre.self) { oeuvre in
            OeuvreDetaille_View(oeuvre: oeuvre)
        }
    }
}

#Preview {
    NavigationStack {
        SheetOeuvre_View(oeuvre: MockData.oeuvres[1])
    }
    
    
}
