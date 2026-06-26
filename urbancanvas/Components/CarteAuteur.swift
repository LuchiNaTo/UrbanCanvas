//
//  CarteAuteur.swift
//  urbancanvas
//
//  Created by Apprenant154 on 24/06/2026.
//

import SwiftUI

struct CarteAuteur: View {
    
    let auteur: Auteur
    
    var body: some View {
        VStack(alignment: .center, spacing: 20) {
            if let imageName = auteur.imageName {
                Image(imageName)
                    .resizable()
                    .scaledToFill()
                    .clipShape(.circle)
                    .frame(width: 64, height: 64)
                    
            } else {
                Image(systemName: "person.slash.fill")
                    .resizable()
                    .padding(12)
                    .background(.bgGray)
                    .clipShape(.circle)
                    .frame(width: 64, height: 64)
            }
            
            Text(auteur.nom)
                .font(.callout)
                .foregroundStyle(.accent)
                .fontWeight(.semibold)

            
            VStack {
                InfoText(titre: "Âge", valeur: auteur.ageAffiche)
                InfoText(titre: "Origines", valeur: auteur.origines)
                InfoText(titre: "Style", valeur: auteur.styleDePredilection)
            }
            .font(.caption2)
            
            if let siteWebResolu = auteur.siteWeb {
                Link(destination: URL(string: siteWebResolu)!) {
                    Text("Site web")
                        .frame(maxWidth: .infinity)
                        .font(.caption2)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding(.vertical, 6)
                        .background(.orangeSecondary)
                        .clipShape(.rect(cornerRadius: 26))
                        .padding(.horizontal, 4)
                    
                }
            } else {
                Text("Site indisponible")
                    .frame(maxWidth: .infinity)
                    .font(.caption2)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .padding(.vertical, 6)
                    .background(.orangeSecondary.secondary)
                    .clipShape(.rect(cornerRadius: 26))
                    .padding(.horizontal, 4)
            }
        }
        .padding(12)
        .background()
        .clipShape(RoundedRectangle(cornerRadius: 24))
        
        
    }
}

#Preview {
    VStack {
        CarteAuteur(auteur: MockData.auteurs[0])
    }
    .frame(maxWidth: .infinity)
    .frame(maxHeight: .infinity)
    .background(.bgGray)

}
