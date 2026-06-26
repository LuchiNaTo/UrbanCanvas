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
    var missionAbandonnee = false

    // Retrouve les oeuvres de la mission à partir des IDs stockés
    var oeuvresMission: [Oeuvre] {
        mission.oeuvreIDs.compactMap { id in
            oeuvres.first { $0.id == id }
        }
    }

    // Compte uniquement les oeuvres de la mission déjà découvertes
    var progress: Int {
        oeuvresMission.filter { $0.estDecouverte }.count
    }
    
    // Helper en pourcentage pour la gauge
    var pourcentageProgressionGlobale: Int {
        guard totalOeuvres > 0 else { return 0 }
        return Int((Double(oeuvresDecouvertes) / Double(totalOeuvres)) * 100)
    }

    // Nombres d'oeuvres découvertes au total
    var oeuvresDecouvertes: Int {
        oeuvres.filter { $0.estDecouverte }.count
    }

    // Nombre d'oeuvres au total pour la mission en cours
    var total: Int {
        oeuvresMission.count
    }
    
        // Nombres d'oeuvres totales dans les données
    var totalOeuvres: Int {
        oeuvres.count
    }

    // Texte de progression pour la mission en cours
    var texteProgression: String {
        "\(progress) œuvres découvertes sur \(total)"
    }

    // Texte de progression pour un suivi des découvertes global
    var texteProgressionGlobale: String {
        "\(oeuvresDecouvertes) œuvres découvertes sur \(totalOeuvres)"
    }

    // Vérifie que toutes les oeuvres de la mission sont découvertes
    var missionTerminee: Bool {
        !missionAbandonnee && total > 0 && progress == total
    }
    
    var aUneMissionEnCours: Bool {
        !missionAbandonnee && total > 0
    }

    // Vérifie qu’il reste assez d’oeuvres et assez de types différents
    var peutGenererMission: Bool {
        let oeuvresDisponibles = oeuvres.filter { !$0.estDecouverte }
        let typesDisponibles = Set(oeuvresDisponibles.map { $0.type })

        return oeuvresDisponibles.count >= 3 && typesDisponibles.count >= 2
    }

    func genererNouvelleMission() {
        rapportMission = nil
        missionAbandonnee = false

        // Récupère les oeuvres non découvertes dans un ordre aléatoire
        let oeuvresDisponibles =
            oeuvres
            .filter { !$0.estDecouverte }
            .shuffled()

        // Annule la génération si les conditions minimales ne sont pas remplies
        guard peutGenererMission else {
            mission = Mission()
            rapportMission =
                "Il n’y a plus assez d’œuvres à découvrir pour générer une nouvelle mission."
            return
        }

        // Choisit un nombre aléatoire d’oeuvres entre 3 et 5 maximum
        let nombreOeuvres = Int.random(in: 3...min(5, oeuvresDisponibles.count))
        var selection: [Oeuvre] = []

        // Sélectionne d’abord des oeuvres avec des auteurs différents
        for oeuvre in oeuvresDisponibles {
            let auteurDejaPresent = selection.contains {
                $0.auteurID == oeuvre.auteurID
            }

            if !auteurDejaPresent {
                selection.append(oeuvre)
            }

            if selection.count == nombreOeuvres {
                break
            }
        }

        // Complète la sélection s’il n’y a pas assez d’auteurs différents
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

        // Remplace une oeuvre si la sélection n’a pas au moins deux types différents
        if Set(selection.map { $0.type }).count < 2,
            let premierType = selection.first?.type,
            let remplacement = oeuvresDisponibles.first(where: { oeuvre in
                !selection.contains { $0.id == oeuvre.id }
                    && oeuvre.type != premierType
            })
        {
            selection[selection.count - 1] = remplacement
        }

        // Crée la mission avec uniquement les IDs des oeuvres sélectionnées
        mission = Mission(
            oeuvreIDs: selection.map { $0.id }
        )
    }

    func abandonnerMission() {
        // Adapte le texte selon le singulier ou le pluriel.
        let mot = progress <= 1 ? "œuvre découverte" : "œuvres découvertes"
        rapportMission = "Mission abandonnée : \(progress) \(mot) sur \(total)."
        missionAbandonnee = true
    }

    func marquerCommeDecouverte(_ oeuvre: Oeuvre) {
        // Retrouve l’oeuvre dans le tableau principal avant de la modifier.
        guard let index = oeuvres.firstIndex(where: { $0.id == oeuvre.id })
        else {
            return
        }

        oeuvres[index].estDecouverte = true
    }

    // Permet de finir les missions
    func finirLesMissions() {
        mission = Mission()
        rapportMission = nil
    }

    // Permet de découvrir à nouveau les oeuvres
    func resetOeuvresDecouvertes() {
        for index in oeuvres.indices {
            oeuvres[index].estDecouverte = false
        }

        mission = Mission()
        rapportMission = nil
    }
}
