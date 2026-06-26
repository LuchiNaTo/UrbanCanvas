    //
    //  Missions+View.swift
    //  urbancanvas
    //
    //  Created by Apprenant154 on 25/06/2026.
    //

import SwiftUI

struct Missions_View: View {
    let missionStore: MissionStore
    
    private var navTitle: String {
        if missionStore.missionTerminee {
            return "Mission terminée !"
        } else if missionStore.aUneMissionEnCours {
            return "Mission en cours"
        } else {
            return "Missions"
        }
    }
    
        // Permet une transition fluide
    private var screenTransition: AnyTransition {
        .scale.combined(with: .opacity)
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                if missionStore.missionTerminee {
                    ecranMissionTerminee
                        .transition(screenTransition)

                } else if missionStore.aUneMissionEnCours {
                    missionEnCoursView
                        .transition(screenTransition)

                } else {
                    ecranDepartView
                        .transition(screenTransition)

                }
            }
            .padding(.vertical)

        }
        .background(.bgGray)
        .safeAreaInset(edge: .bottom) {
            if !missionStore.aUneMissionEnCours {
                progressionGlobaleView
            }
        }
        .navigationBarTitleDisplayMode(missionStore.aUneMissionEnCours ? .large : .inline)
        .navigationTitle(navTitle)
        .navigationSubtitle(
            missionStore.aUneMissionEnCours && !missionStore.missionTerminee
            ? "^[\(missionStore.progress) œuvre découverte](inflect: true) sur \(missionStore.total)"
            : ""
        )
        .navigationDestination(for: Oeuvre.self) { oeuvre in
            OeuvreDetaille_View(oeuvre: oeuvre)
        }
    }
    
    private var ecranDepartView: some View {
        VStack(spacing: 20) {
            
            Image(systemName: missionStore.peutGenererMission ? "flag.circle.fill" : "exclamationmark.circle.fill")
                .font(.system(size: 64))
                .foregroundStyle(missionStore.peutGenererMission ? .accent : .textSecondary)
            
            VStack(spacing: 8) {
                Text(missionStore.peutGenererMission ? "Prêt pour une mission ?" : "Aucune mission disponible")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(
                    missionStore.peutGenererMission
                    ? "Découvrez une sélection d'œuvres urbaines choisies pour vous."
                    : "Il n’y a plus assez d’œuvres disponibles pour générer une nouvelle mission."
                )
                .font(.subheadline)
                .foregroundStyle(.textSecondary)
                .multilineTextAlignment(.center)
            }
            
            if let rapportMission = missionStore.rapportMission {
                HStack(spacing: 12) {
                    Gauge(
                        value: Double(missionStore.progress),
                        in: 0...Double(max(missionStore.total, 1))
                    ) {
                        Image(systemName: "flag.checkered")
                    } currentValueLabel: {
                        Text("\(missionStore.progress)/\(missionStore.total)")
                            .fontWeight(.bold)
                    }
                    .gaugeStyle(.accessoryCircularCapacity)
                    .tint(.orangeSecondary)
                    
                    Text(rapportMission)
                        .font(.subheadline)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(.background)
                .clipShape(.rect(cornerRadius: 16))
            }
            
            if missionStore.peutGenererMission {
                Button {
                    withAnimation {
                        missionStore.genererNouvelleMission()
                    }
                } label: {
                    Text("Générer une mission")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.glassProminent)
                .tint(.orangeSecondary)
            } else {
                Button {
                    withAnimation {
                        missionStore.resetOeuvresDecouvertes()
                    }
                } label: {
                    Text("Réinitialiser les œuvres")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.orangeSecondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
    }
    
    private var missionEnCoursView: some View {
        VStack(alignment: .leading, spacing: 16) {
            ForEach(Array(missionStore.mission.oeuvreIDs.enumerated()), id: \.element) { index, oeuvreID in
                if let oeuvre = missionStore.oeuvres.first(where: { $0.id == oeuvreID }) {
                    MissionCard(
                        numero: index + 1,
                        oeuvre: oeuvre,
                        onMarquerDecouverte: {
                            withAnimation {
                                missionStore.marquerCommeDecouverte(oeuvre)
                            }
                        }
                    )
                    .padding(.horizontal)
                }
            }
            
            Button {
                withAnimation {
                    missionStore.abandonnerMission()
                }
            } label: {
                Text("Abandonner la mission")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .tint(.red)
            .padding(.horizontal)
        }
    }
    
    private var ecranMissionTerminee: some View {
        VStack(spacing: 32) {
            VStack(spacing: 20) {
                Image(systemName: "trophy.fill")
                    .font(.system(size: 80))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.yellow, .orange],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .shadow(color: .yellow.opacity(0.4), radius: 24)
                    .symbolEffect(.bounce, value: missionStore.missionTerminee)
                
                VStack(spacing: 8) {
                    Text("Bravo !")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    HStack {
                        Gauge(value: Double(missionStore.total), in: 0...Double(max(missionStore.total, 1))) {
                            Image(systemName: "trophy.fill")
                        } currentValueLabel: {
                            Text("\(missionStore.total)/\(missionStore.total)")
                                .fontWeight(.bold)
                        }
                        .gaugeStyle(.accessoryCircularCapacity)
                        .tint(.orangeSecondary)
                        
                        Text("Mission réussie : ^[\(missionStore.total) œuvre urbaine](inflect: true) découverte.")
                            .font(.title3)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    
                }
            }
            
            Divider()
            
            if missionStore.peutGenererMission {
                VStack(spacing: 12) {
                    Text("Prêt pour la suite ?")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                    
                    HStack(spacing: 12) {
                        Button {
                            withAnimation {
                                missionStore.finirLesMissions()
                            }
                        } label: {
                            Text("Terminer")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.bordered)
                        .tint(.accent)
                        
                        Button {
                            withAnimation {
                                missionStore.genererNouvelleMission()
                            }
                        } label: {
                            Text("Nouvelle mission")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.orangeSecondary)
                    }
                }
            } else {
                VStack(spacing: 16) {
                    Text("Toutes les missions disponibles sont terminées.")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                    
                    Text("Il n’y a plus assez d’œuvres disponibles pour générer une nouvelle mission.")
                        .font(.subheadline)
                        .foregroundStyle(.textSecondary)
                        .multilineTextAlignment(.center)
                    
                    Button {
                        withAnimation {
                            missionStore.finirLesMissions()
                        }
                    } label: {
                        Text("Terminer")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.orangeSecondary)
                }
            }
        }
        .padding(24)
        .padding(.top, 40)
        .frame(maxWidth: .infinity)
    }
    
    private var progressionGlobaleView: some View {
        VStack(alignment: .center, spacing: 8) {
            Gauge(
                value: Double(missionStore.oeuvresDecouvertes),
                in: 0...Double(missionStore.totalOeuvres)
            ) {
                Label("Progression globale", systemImage: "flag.checkered")
            } currentValueLabel: {
                Text("\(missionStore.pourcentageProgressionGlobale) %")
            }
            .gaugeStyle(.linearCapacity)
            .tint(.orangeSecondary)
            
            Text(missionStore.texteProgressionGlobale)
                .font(.caption)
                .foregroundStyle(.textSecondary)
        }
        .padding()
        .background(.background)
        .clipShape(.rect(cornerRadius: 20))
        .padding(.horizontal)
        .padding(.bottom, 8)
    }
}

#Preview {
    NavigationStack {
        Missions_View(missionStore: MissionStore())
    }
}
