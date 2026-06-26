//
//  OeuvreDetaille+View.swift
//  urbancanvas
//
//  Created by Apprenant154 on 23/06/2026.
//

import SwiftUI
import MapKit


struct OeuvreDetaille_View: View {
    let oeuvre: Oeuvre
    
    var auteurNom: String {
        MockData.auteur(for: oeuvre)?.nom ?? "Auteur inconnu"
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                // Lire la donnée de l'écran, permet de pouvoir récupérer la taille de l'écran actuel afin d'ajuster en fonction de la taille de l'appareil
                GeometryReader { geometry in
                    Image(oeuvre.imageName)
                        .resizable()
                        .scaledToFill()
                        .frame(width: geometry.size.width, height: 280)
                        .clipped()
                        .clipShape(ConcentricRectangle(corners: .concentric))
                }
                .frame(height: 280)
                
                VStack(alignment: .leading, spacing: 20) {
                    
                    HStack(spacing: 8) {
                        Text(oeuvre.nom)
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundStyle(.accent)
                        
                        if oeuvre.estDecouverte {
                            Image(systemName: "star.fill")
                                .foregroundStyle(.yellow)
                                .font(.title3)
                                .symbolEffect(.bounce, value: oeuvre.estDecouverte)
                        }
                    }
                    
                    Text(oeuvre.description)
                        .font(.footnote)
                        .lineSpacing(2)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        VStack(alignment: .leading, spacing: 4) {
                            InfoText(titre: "Type", valeur: oeuvre.type.rawValue)
                            InfoText(titre: "Condition", valeur: oeuvre.condition)
                            InfoText(titre: "Date", valeur: formatDateMonthYear(oeuvre.date))
                            InfoText(titre: "Auteur", valeur: auteurNom)
                            InfoText(titre: "Localisation", valeur: oeuvre.localisation.adresseComplete)
                            
                            Text(oeuvre.localisation.coordonneesTexte)
                        }

                    }
                    .font(.footnote)

                    Map(
                        initialPosition: .region(
                            MKCoordinateRegion(
                                center: oeuvre.localisation.coordinate,
                                span: MKCoordinateSpan(
                                    latitudeDelta: 0.01,
                                    longitudeDelta: 0.01
                                )
                            )
                        )
                    ) {
                        Annotation(oeuvre.nom, coordinate: oeuvre.localisation.coordinate) {
                            Image(oeuvre.imageName)
                                .resizable()
                                .scaledToFill()
                                .scaleEffect(2)
                                .frame(width: 48, height: 48)
                                .clipShape(Circle())
                                .overlay {
                                    Circle()
                                        .stroke(.white, lineWidth: 3)
                                }
                        }
                    }
                    .frame(height: 150)
                    .clipShape(.rect(cornerRadius: 26))
                    .allowsHitTesting(false)
                    
                    Text("Image fournie par MauMA")
                        .font(.footnote)
                        .padding(.bottom, 24)

                }
                .padding(.horizontal, 24)
                
            }
        }
        .background(Color.bgGray)
        .ignoresSafeArea()
        .scrollIndicators(.hidden)
    }
}

#Preview {
    OeuvreDetaille_View(oeuvre: MockData.oeuvres[1])
}
