//
//  InfoText.swift
//  urbancanvas
//
//  Created by Apprenant154 on 23/06/2026.
//

import SwiftUI

struct InfoText: View {
    let titre: String
    let valeur: String
    
    var body: some View {
        Text("\(Text(titre + " :").bold()) \(valeur)")
    }
}
