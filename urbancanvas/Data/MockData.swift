//
//  MockData.swift
//  urbancanvas
//
//  Created by Apprenant154 on 22/06/2026.
//



import Foundation

enum MockData {
    
    static let auteurs: [Auteur] = [
        Auteur(
            id: "kan-dmv",
            nom: "KAN DMV",
            age: 49,
            origines: "France",
            styleDePredilection: "Pointillisme",
            imageName: nil,
            siteWeb: nil
        ),
        
        Auteur(
            id: "seth-globepainter",
            nom: "Seth Globepainter",
            age: 54,
            origines: "France",
            styleDePredilection: "Mural",
            imageName: "seth-globepainter",
            siteWeb: nil
        ),
        
        Auteur(
            id: "kitsune-jolene",
            nom: "Kitsune Jolene",
            age: 34,
            origines: "Belgique",
            styleDePredilection: "Mural",
            imageName: "kitsune-jolene",
            siteWeb: nil
        ),
        
        Auteur(
            id: "aero",
            nom: "Aero",
            age: nil,
            origines: "France",
            styleDePredilection: "Aérographe",
            imageName: "aero",
            siteWeb: nil
        ),
        
        Auteur(
            id: "jdl",
            nom: "JDL",
            age: 30,
            origines: "Pays-Bas",
            styleDePredilection: "Mural",
            imageName: "jdl",
            siteWeb: nil
        ),
        
        Auteur(
            id: "shepard-fairey",
            nom: "Shepard Fairey",
            age: 56,
            origines: "USA",
            styleDePredilection: "Stencil",
            imageName: "shepard-fairey",
            siteWeb: nil
        )
    ]
    
    static let oeuvres: [Oeuvre] = [
        Oeuvre(
            id: "liberte-egalite-fraternite",
            nom: "Liberté Égalité Fraternité",
            description: "Œuvre urbaine engagée utilisant les codes graphiques du stencil et de l’affiche politique. Elle met en avant des valeurs fortes dans l’espace public.",
            imageName: "liberte-egalite-fraternite",
            type: .stencil,
            condition: "Bonne",
            date: DateHelper(2016, 6, 14),
            auteurID: "shepard-fairey",
            localisation: Localisation(
                adresse: "Paris",
                ville: "Paris",
                latitude: 48.8566,
                longitude: 2.3522
            )
        ),
        
        Oeuvre(
            id: "joconde-marseille",
            nom: "La Joconde de Marseille",
            description: "Fresque murale inspirée de la célèbre Mona Lisa. L’œuvre transforme une icône classique en peinture urbaine contemporaine visible dans la ville.",
            imageName: "joconde-marseille",
            type: .mural,
            condition: "Bonne",
            date: DateHelper(2022, 3, 1),
            auteurID: "seth-globepainter",
            localisation: Localisation(
                adresse: "1 Place de la Bourse",
                ville: "Marseille",
                latitude: 43.2965,
                longitude: 5.3765
            )
        ),
        
        Oeuvre(
            id: "maison-de-cecile",
            nom: "La maison de Cécile",
            description: "Fresque murale colorée intégrée à une façade urbaine. L’œuvre donne une identité forte au lieu et transforme le bâtiment en support artistique.",
            imageName: "maison-de-cecile",
            type: .mural,
            condition: "Bonne",
            date: DateHelper(2021, 5, 12),
            auteurID: "kitsune-jolene",
            localisation: Localisation(
                adresse: "Rue des Petites Écuries",
                ville: "Paris",
                latitude: 48.8732,
                longitude: 2.3506
            )
        ),
        
        Oeuvre(
            id: "chloe",
            nom: "Chloé",
            description: "Portrait monumental peint sur un mur. Le format vertical et le traitement expressif du visage donnent une forte présence à l’œuvre dans l’espace urbain.",
            imageName: "chloe",
            type: .mural,
            condition: "Moyenne",
            date: DateHelper(2020, 9, 20),
            auteurID: "jdl",
            localisation: Localisation(
                adresse: "Cours Julien",
                ville: "Marseille",
                latitude: 43.2940,
                longitude: 5.3831
            )
        ),
        
        Oeuvre(
            id: "pa-278",
            nom: "PA_278",
            description: "Petite œuvre inspirée de l’esthétique pixel art, placée dans l’espace urbain comme un détail à découvrir au détour d’une rue.",
            imageName: "pa-278",
            type: .invaders,
            condition: "Bonne",
            date: DateHelper(2018, 4, 7),
            auteurID: "kan-dmv",
            localisation: Localisation(
                adresse: "Rue de Rivoli",
                ville: "Paris",
                latitude: 48.8559,
                longitude: 2.3600
            )
        ),
        
        Oeuvre(
            id: "chuuut",
            nom: "Chuuut...",
            description: "Œuvre au pochoir représentant un personnage invitant au silence. Son emplacement crée un contraste entre l’agitation urbaine et un message discret.",
            imageName: "chuuut",
            type: .stencil,
            condition: "Bonne",
            date: DateHelper(2011, 8, 18),
            auteurID: "aero",
            localisation: Localisation(
                adresse: "Place Igor Stravinsky",
                ville: "Paris",
                latitude: 48.8597,
                longitude: 2.3517
            )
        ),
        
        Oeuvre(
            id: "tigre-et-cigale",
            nom: "Le Tigre et la Cigale",
            description: "Fresque murale mêlant animalité, couleurs vives et narration visuelle. Elle apporte une présence forte au quartier dans lequel elle est située.",
            imageName: "tigre-et-cigale",
            type: .mural,
            condition: "Bonne",
            date: DateHelper(2022, 10, 3),
            auteurID: "kitsune-jolene",
            localisation: Localisation(
                adresse: "Boulevard National",
                ville: "Marseille",
                latitude: 43.3102,
                longitude: 5.3895
            )
        )/*,
        
        Oeuvre(
            id: "mosaique-urbaine",
            nom: "Mosaïque urbaine",
            description: "Composition murale faite de fragments colorés. L’œuvre joue avec la texture du mur et rappelle les codes de la mosaïque contemporaine.",
            imageName: "mosaique-urbaine",
            type: .mosaique,
            condition: "Moyenne",
            date: DateHelper(2019, 2, 11),
            auteurID: "kan-dmv",
            localisation: Localisation(
                adresse: "Rue Saint-Maur",
                ville: "Paris",
                latitude: 48.8644,
                longitude: 2.3793
            )
        ),
        
        Oeuvre(
            id: "lettres-vives",
            nom: "Lettres vives",
            description: "Œuvre calligraphique composée de lignes dynamiques et de formes typographiques. Elle transforme l’écriture en geste visuel.",
            imageName: "lettres-vives",
            type: .calligraphie,
            condition: "Bonne",
            date: DateHelper(2023, 1, 25),
            auteurID: "aero",
            localisation: Localisation(
                adresse: "Rue de la République",
                ville: "Marseille",
                latitude: 43.2994,
                longitude: 5.3731
            )
        ),
        
        Oeuvre(
            id: "visage-orange",
            nom: "Visage orange",
            description: "Portrait expressif réalisé sur un support mural. Les couleurs chaudes et le cadrage serré donnent une forte intensité au regard.",
            imageName: "visage-orange",
            type: .mural,
            condition: "Abîmée",
            date: DateHelper(2018, 11, 6),
            auteurID: "seth-globepainter",
            localisation: Localisation(
                adresse: "Rue Oberkampf",
                ville: "Paris",
                latitude: 48.8663,
                longitude: 2.3770
            )
        )*/
    ]
    
    static func auteur(for oeuvre: Oeuvre) -> Auteur? {
        auteurs.first { $0.id == oeuvre.auteurID }
    }
    
    static func oeuvres(for auteur: Auteur) -> [Oeuvre] {
        oeuvres.filter { $0.auteurID == auteur.id }
    }
}
