//
//  MapOeuvre+View.swift
//  urbancanvas
//
//  Created by Apprenant154 on 23/06/2026.
//

import SwiftUI
import MapKit

struct MapOeuvre_View: View {
    let oeuvres : [Oeuvre]
    var body: some View {
        Map()
    }
}

#Preview {
    MapOeuvre_View(oeuvres: MockData.oeuvres)
}
