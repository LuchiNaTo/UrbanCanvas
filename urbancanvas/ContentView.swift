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
                Tab("Street Arts", systemImage: "paintbrush.pointed.fill") {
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
