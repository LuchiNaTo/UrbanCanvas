    //
    //  Oeuvres_View.swift
    //  urbancanvas
    //

import SwiftUI

enum OeuvresDisplayMode: String, CaseIterable, Identifiable {
    case liste = "Liste"
    case carte = "Carte"
    
    var id: String { rawValue }
}

struct Oeuvres_View: View {
    let oeuvres: [Oeuvre]
    
    @State private var displayMode: OeuvresDisplayMode = .liste
    @State private var selectedFilter: ArtFilter = .tous
    @State private var isFilterPresented = false
    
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
        Group {
            switch displayMode {
            case .liste:
                StreetArtList_View(oeuvres: oeuvresFiltrees, selectedFilter: $selectedFilter, isFilterPresented: $isFilterPresented)

                
            case .carte:
                MapOeuvre_View(oeuvres: oeuvresFiltrees)

            }
        }
        .background(.bgGray)
        .scrollContentBackground(.hidden)

        .navigationTitle("Liste des Street arts")
        .navigationBarTitleDisplayMode(displayMode == .liste ? .large : .inline)
        .navigationDestination(for: Oeuvre.self) { oeuvre in
            OeuvreDetaille_View(oeuvre: oeuvre)
        }
        .toolbar {
            ToolbarItem(placement: .principal) {
                Picker("Affichage", selection: $displayMode) {
                    ForEach(OeuvresDisplayMode.allCases) { mode in
                        Text(mode.rawValue)
                            .tag(mode)
                    }
                }
                .pickerStyle(.segmented)
                .frame(width: 270)
            }

            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    isFilterPresented = true
                } label: {
                    Image(systemName: selectedFilter == .tous ? "line.3.horizontal.decrease.circle" : "line.3.horizontal.decrease.circle.fill")

                }
                .tint(selectedFilter == .tous ? Color.primary : Color.accentColor)
                .confirmationDialog(
                    "Liste des filtres",
                    isPresented: $isFilterPresented,
                    titleVisibility: .visible
                ) {
                    ForEach(filtres) { filtre in
                        Button {
                            selectedFilter = filtre
                        } label: {
                            Text(selectedFilter == filtre ? "✓ \(filtre.titre)" : filtre.titre)
                        }
                        
                    }
                } message: {
                    Text("Choisissez un type d’art")
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        Oeuvres_View(oeuvres: MockData.oeuvres)
    }
}
