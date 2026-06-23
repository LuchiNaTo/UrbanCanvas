//
//  LigneListe.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//

import SwiftUI

struct LigneListe: View {
    var oeuvre: Oeuvre
    var body: some View {
        HStack(alignment: .center, spacing: 8) {
            Image(oeuvre.imageName)
                .resizable(resizingMode: .stretch)
                .scaledToFill()
                .frame(width: 60, height: 60)
                .clipShape(.circle)
                
            VStack(alignment: .leading) {
                Text(oeuvre.nom)
                Label(oeuvre.localisation.ville, systemImage: "mappin.circle.fill")
                    .foregroundStyle(.textSecondary)
                    .labelIconToTitleSpacing(4)
            }
            Spacer()
        }
        .frame(maxWidth: .infinity)
        
    }
    
    init(_ oeuvre: Oeuvre) {
        self.oeuvre = oeuvre
    }
}

#Preview {
    LigneListe(MockData.oeuvres[6])
}
