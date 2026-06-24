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
            siteWeb: "https://google.com"
        ),
        
        Auteur(
            id: "kitsune-jolene",
            nom: "Kitsune Jolene",
            age: 34,
            origines: "Belgique",
            styleDePredilection: "Mural",
            imageName: "kitsune-jolene",
            siteWeb: "https://google.com"
        ),
        Auteur(
            id: "aero",
            nom: "Aero",
            age: nil,
            origines: "France",
            styleDePredilection: "Aérographe",
            imageName: "aero",
            siteWeb: "https://google.com"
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
            siteWeb: "https://google.com"
        )
    ]
    
    static let oeuvres: [Oeuvre] = [
        Oeuvre(
            id: "liberte-egalite-fraternite",
            nom: "Liberté Égalité Fraternité",
            description: "Cette œuvre monumentale reprend les codes visuels de l’affiche engagée et du stencil pour inscrire un message politique fort dans l’espace urbain. À travers l’utilisation de couleurs franches, de formes graphiques puissantes et d’une composition immédiatement lisible, elle transforme la façade en support de mémoire collective. « Liberté Égalité Fraternité » rappelle les valeurs républicaines françaises tout en les confrontant à la réalité de la rue, lieu de passage, de débat et d’expression populaire. L’œuvre invite les passant·es à redécouvrir un slogan familier sous une forme artistique contemporaine.",
            imageName: "liberte-egalite-fraternite",
            type: .stencil,
            condition: "Bonne",
            date: DateHelper(2016, 6, 14),
            auteurID: "shepard-fairey",
            localisation: Localisation(
                adresse: "Place de l’Hôtel de Ville",
                codePostal: "75004",
                ville: "Paris",
                latitude: 48.8566,
                longitude: 2.3522
            )
        ),
        
        Oeuvre(
            id: "joconde-marseille",
            nom: "La Joconde de Marseille",
            description: "Dans le cadre de l’exposition « La Joconde, exposition immersive » au Palais de la Bourse à Marseille, coproduite par le Grand Palais Immersif et le Musée du Louvre, le MauMA : Musée des arts urbains de Marseille a donné « carte blanche » à l’artiste Kan / DMV pour la réalisation de l’œuvre « La Joconde de Marseille ». Produite et coordonnée par Méta 2, elle est la première représentation urbaine de la célèbre Mona Lisa au sein de la cité phocéenne. En transposant une icône majeure de l’histoire de l’art dans l’espace public, l’œuvre crée un dialogue entre patrimoine classique, culture populaire et street art contemporain.",
            imageName: "joconde-marseille",
            type: .harlftone,
            condition: "Bonne",
            date: DateHelper(2022, 3, 1),
            auteurID: "kan-dmv",
            localisation: Localisation(
                adresse: "Palais de la Bourse",
                codePostal: "13001",
                ville: "Marseille",
                latitude: 43.2965,
                longitude: 5.3765
            )
        ),
        
        Oeuvre(
            id: "maison-de-cecile",
            nom: "La maison de Cécile",
            description: "« La maison de Cécile » est une fresque murale qui transforme une façade ordinaire en véritable surface narrative. Par son échelle, ses couleurs et son intégration dans l’architecture existante, l’œuvre donne une identité singulière au bâtiment et attire le regard dans le paysage urbain. Elle joue avec la verticalité du mur, les ouvertures de la façade et la vie du quartier pour créer une présence douce mais marquante. Cette réalisation illustre la capacité du street art à modifier la perception d’un lieu du quotidien et à créer un point de repère visuel pour les habitant·es comme pour les visiteur·ses.",
            imageName: "maison-de-cecile",
            type: .mural,
            condition: "Bonne",
            date: DateHelper(2021, 5, 12),
            auteurID: "kitsune-jolene",
            localisation: Localisation(
                adresse: "Rue des Petites Écuries",
                codePostal: "75010",
                ville: "Paris",
                latitude: 48.8732,
                longitude: 2.3506
            )
        ),
        
        Oeuvre(
            id: "chloe",
            nom: "Chloé",
            description: "« Chloé » est un portrait monumental réalisé directement sur un mur urbain. L’œuvre met en avant un visage expressif dont le regard semble dialoguer avec les passant·es. Le choix du format vertical, la précision des traits et la présence humaine au centre de la composition donnent à la fresque une forte intensité émotionnelle. En s’inscrivant dans l’espace public, ce portrait sort du cadre traditionnel de la galerie pour rejoindre la ville, ses mouvements et ses usages. L’œuvre apporte une dimension intime à un environnement collectif et transforme le mur en lieu de rencontre visuelle.",
            imageName: "chloe",
            type: .mural,
            condition: "Moyenne",
            date: DateHelper(2020, 9, 20),
            auteurID: "jdl",
            localisation: Localisation(
                adresse: "Cours Julien",
                codePostal: "13006",
                ville: "Marseille",
                latitude: 43.2940,
                longitude: 5.3831
            )
        ),
        
        Oeuvre(
            id: "pa-278",
            nom: "PA_278",
            description: "« PA_278 » s’inscrit dans l’esthétique du pixel art et de l’intervention urbaine discrète. Contrairement aux fresques monumentales, cette œuvre repose sur le principe de la découverte : elle se révèle au regard attentif, au détour d’une rue, comme un fragment ludique intégré au décor de la ville. Sa forme rappelle les univers du jeu vidéo et de la mosaïque contemporaine, créant un pont entre culture numérique et espace public. Par sa taille réduite et son emplacement, l’œuvre transforme l’exploration urbaine en chasse aux détails et invite les passant·es à observer leur environnement avec plus d’attention.",
            imageName: "pa-278",
            type: .invaders,
            condition: "Bonne",
            date: DateHelper(2018, 4, 7),
            auteurID: "kan-dmv",
            localisation: Localisation(
                adresse: "Rue de Rivoli",
                codePostal: "75004",
                ville: "Paris",
                latitude: 48.8559,
                longitude: 2.3600
            )
        ),
        
        Oeuvre(
            id: "chuuut",
            nom: "Chuuut...",
            description: "« Chuuut... » est une œuvre au pochoir qui met en scène un personnage invitant au silence. Placée dans un environnement urbain souvent animé, elle crée un contraste fort entre le bruit de la ville et le geste calme représenté. Le stencil permet une lecture rapide et directe : en quelques formes, l’image transmet une attitude, une émotion et un message. L’œuvre joue avec le contexte dans lequel elle apparaît, transformant un simple mur en support d’interpellation poétique. Elle rappelle que le street art peut être spectaculaire, mais aussi discret, subtil et presque murmuré.",
            imageName: "chuuut",
            type: .stencil,
            condition: "Bonne",
            date: DateHelper(2011, 8, 18),
            auteurID: "aero",
            localisation: Localisation(
                adresse: "Place Igor Stravinsky",
                codePostal: "75004",
                ville: "Paris",
                latitude: 48.8597,
                longitude: 2.3517
            )
        ),
        
        Oeuvre(
            id: "tigre-et-cigale",
            nom: "Le Tigre et la Cigale",
            description: "« Le Tigre et la Cigale » est une fresque murale qui mêle imaginaire animalier, couleurs expressives et narration visuelle. Par son titre et sa composition, l’œuvre évoque une rencontre entre force et fragilité, entre présence imposante et détail poétique. Elle s’intègre au quartier comme une scène ouverte, visible par toutes et tous, et transforme le mur en espace de récit. Les formes, les contrastes et l’énergie de la peinture donnent à la fresque une dimension vivante, presque théâtrale. L’œuvre participe à l’identité visuelle du lieu et encourage les passant·es à s’arrêter, observer et interpréter.",
            imageName: "tigre-et-cigale",
            type: .mural,
            condition: "Bonne",
            date: DateHelper(2022, 10, 3),
            auteurID: "kitsune-jolene",
            localisation: Localisation(
                adresse: "Boulevard National",
                codePostal: "13003",
                ville: "Marseille",
                latitude: 43.3102,
                longitude: 5.3895
            )
        )/*,
          
          Oeuvre(
          id: "mosaique-urbaine",
          nom: "Mosaïque urbaine",
          description: "« Mosaïque urbaine » est une composition construite à partir de fragments colorés qui dialoguent avec la matière du mur. L’œuvre reprend les principes traditionnels de la mosaïque tout en les adaptant à un contexte contemporain et urbain. Chaque élément semble participer à un ensemble plus vaste, créant un jeu de textures, de formes et de rythmes visuels. Sa présence dans la rue permet de rapprocher une technique ancienne d’un usage actuel de l’espace public. L’œuvre invite à regarder la ville comme une surface composée de détails, de traces et de morceaux d’histoires assemblés.",
          imageName: "mosaique-urbaine",
          type: .mosaique,
          condition: "Moyenne",
          date: DateHelper(2019, 2, 11),
          auteurID: "kan-dmv",
          localisation: Localisation(
          adresse: "Rue Saint-Maur",
          codePostal: "75011",
          ville: "Paris",
          latitude: 48.8644,
          longitude: 2.3793
          )
          ),
          
          Oeuvre(
          id: "lettres-vives",
          nom: "Lettres vives",
          description: "« Lettres vives » explore la frontière entre écriture, geste graphique et peinture murale. L’œuvre transforme les lettres en formes dynamiques, presque en mouvement, et donne à la typographie une dimension visuelle autonome. Plus qu’un simple texte à lire, la calligraphie devient ici une image à parcourir du regard. Les lignes, les courbes et les contrastes créent une composition énergique qui dialogue avec l’architecture environnante. En intégrant l’écriture dans l’espace public, l’œuvre rappelle que les murs de la ville sont aussi des supports de langage, d’expression et de transmission.",
          imageName: "lettres-vives",
          type: .calligraphie,
          condition: "Bonne",
          date: DateHelper(2023, 1, 25),
          auteurID: "aero",
          localisation: Localisation(
          adresse: "Rue de la République",
          codePostal: "13002",
          ville: "Marseille",
          latitude: 43.2994,
          longitude: 5.3731
          )
          ),
          
          Oeuvre(
          id: "visage-orange",
          nom: "Visage orange",
          description: "« Visage orange » est un portrait mural marqué par l’intensité de ses couleurs chaudes et la force de son expression. Le cadrage resserré concentre l’attention sur le visage, tandis que les nuances orangées donnent à l’ensemble une impression de chaleur, de tension et de présence. L’œuvre joue avec la surface du mur comme avec une toile à grande échelle, tout en restant exposée aux traces du temps et de la ville. Son état légèrement abîmé participe aussi à son histoire : il rappelle que le street art est vivant, fragile et soumis aux transformations de l’espace public.",
          imageName: "visage-orange",
          type: .mural,
          condition: "Abîmée",
          date: DateHelper(2018, 11, 6),
          auteurID: "seth-globepainter",
          localisation: Localisation(
          adresse: "Rue Oberkampf",
          codePostal: "75011",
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
