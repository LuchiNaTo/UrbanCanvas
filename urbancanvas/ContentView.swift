//
//  ContentView.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var missionStore = MissionStore()
    
    var body: some View {
        VStack {
            TabView {
                
                Tab {
                    NavigationStack {
                        Oeuvres_View(oeuvres: missionStore.oeuvres)
                    }
                } label: {
                        Image(systemName: "photo.artframe.circle")
                            .environment(\.symbolVariants, .none)
                        Text("Oeuvres")
                }

                
                Tab {
                    NavigationStack {
                        Auteurs_View(auteurs: MockData.auteurs)
                    }
                } label: {
                    Image(systemName: "person.circle")
                        .environment(\.symbolVariants, .none)
                    Text("Auteurs")
                }
                
                Tab {
                    NavigationStack {
                        Missions_View(missionStore: missionStore)                    }
                } label: {
                    Image(systemName: "flag.circle")
                        .environment(\.symbolVariants, .none)
                    Text("Missions")
                }

            }
        }
    }
}

#Preview {
    ContentView()
}
