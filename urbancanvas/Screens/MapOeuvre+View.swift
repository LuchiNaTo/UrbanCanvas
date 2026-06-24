//
//  MapOeuvre+View.swift
//  urbancanvas
//
//  Created by Apprenant154 on 23/06/2026.
//

import SwiftUI
import MapKit

struct MapOeuvre_View: View {
    let oeuvres: [Oeuvre]
    
    @State private var selectedOeuvre: Oeuvre?
    
    private let franceRegion = MKCoordinateRegion(
        center: CLLocationCoordinate2D(
            latitude: 46.603354,
            longitude: 1.888334
        ),
        span: MKCoordinateSpan(
            latitudeDelta: 12,
            longitudeDelta: 12
        )
    )
    
    var body: some View {
        Map(
            initialPosition: .region(franceRegion),
            selection: $selectedOeuvre
        ) {
            ForEach(oeuvres) { oeuvre in
                Marker(
                    oeuvre.nom,
                    coordinate: oeuvre.localisation.coordinate
                )
                .tint(Color.accentColor)
                .tag(oeuvre)
            }
        }
        .sheet(item: $selectedOeuvre) { oeuvre in
            NavigationStack {
                SheetOeuvre_View(oeuvre: oeuvre)
            }
            .presentationDetents([.medium, .large])
        }
    }
}

#Preview {
    MapOeuvre_View(oeuvres: MockData.oeuvres)
}
