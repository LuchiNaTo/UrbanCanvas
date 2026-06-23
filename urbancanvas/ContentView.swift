//
//  ContentView.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            TabView {
                Tab("Oeuvres", systemImage: "photo.artframe.circle") {
                    NavigationStack {
                        StreetArtList_View(MockData.oeuvres)
                    }
                }
                
                Tab("Auteurs", systemImage: "paintbrush.pointed") {
                    NavigationStack {
                        
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
