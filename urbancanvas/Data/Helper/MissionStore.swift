//
//  MissionStore.swift
//  urbancanvas
//
//  Created by Apprenant154 on 25/06/2026.
//

import Foundation
import Observation

@Observable
final class MissionStore {
    var oeuvres: [Oeuvre] = MockData.oeuvres
    var mission: Mission = Mission()
    var rapportMission: String?
    
    var oeuvresMission: [Oeuvre] {
        mission.oeuvreIDs.compactMap { id in
            oeuvres.first { $0.id == id }
        }
    }
    
    var progress: Int {
        oeuvresMission.filter { $0.estDecouverte }.count
    }
    
    var total: Int {
        oeuvresMission.count
    }
    
    var texteProgression: String {
        "\(progress) œuvres découvertes sur \(total)"
    }
    
    var missionTerminee: Bool {
        total > 0 && progress == total
    }
    
    var aUneMissionEnCours: Bool {
        total > 0
    }
    
    var peutGenererMission: Bool {
        let oeuvresDisponibles = oeuvres.filter { !$0.estDecouverte }
        let typesDisponibles = Set(oeuvresDisponibles.map { $0.type })
        
        return oeuvresDisponibles.count >= 3 && typesDisponibles.count >= 2
    }
    
    func genererNouvelleMission() {
        rapportMission = nil
        
        let oeuvresDisponibles = oeuvres
            .filter { !$0.estDecouverte }
            .shuffled()
        
        guard peutGenererMission else {
            mission = Mission()
            rapportMission = "Il n’y a plus assez d’œuvres à découvrir pour générer une nouvelle mission."
            return
        }
        
        let nombreOeuvres = Int.random(in: 3...min(5, oeuvresDisponibles.count))
        var selection: [Oeuvre] = []
        
        for oeuvre in oeuvresDisponibles {
            let auteurDejaPresent = selection.contains { $0.auteurID == oeuvre.auteurID }
            
            if !auteurDejaPresent {
                selection.append(oeuvre)
            }
            
            if selection.count == nombreOeuvres {
                break
            }
        }
        
        if selection.count < nombreOeuvres {
            for oeuvre in oeuvresDisponibles {
                let dejaSelectionnee = selection.contains { $0.id == oeuvre.id }
                
                if !dejaSelectionnee {
                    selection.append(oeuvre)
                }
                
                if selection.count == nombreOeuvres {
                    break
                }
            }
        }
        
        if Set(selection.map { $0.type }).count < 2,
           let premierType = selection.first?.type,
           let remplacement = oeuvresDisponibles.first(where: { oeuvre in
               !selection.contains { $0.id == oeuvre.id } &&
               oeuvre.type != premierType
           }) {
            selection[selection.count - 1] = remplacement
        }
        
        mission = Mission(
            oeuvreIDs: selection.map { $0.id }
        )
    }
    
    func abandonnerMission() {
        let mot = progress <= 1 ? "œuvre découverte" : "œuvres découvertes"
        rapportMission = "Mission abandonnée : \(progress) \(mot) sur \(total)."
        mission = Mission()
    }
    
    func marquerCommeDecouverte(_ oeuvre: Oeuvre) {
        guard let index = oeuvres.firstIndex(where: { $0.id == oeuvre.id }) else {
            return
        }
        
        oeuvres[index].estDecouverte = true
    }
}
