// Quotely/ Quotely/ InspirationView.swift
// Quotely
//
// Created by Arjang Khademi on 09.03.2026
/*
  ╔════════════════════════════════════════════════════════╗
  ║  █████╗ ██████╗      ██╗ ██╗  ██╗ ███╗   ██╗  ██████╗  ║
  ║ ██╔══██╗██╔══██╗     ██║ ██║  ██║ ████╗  ██║ ██╔════╝  ║
  ║ ███████║██████╔╝     ██║ ███████║ ██╔██╗ ██║ ██║  ███╗ ║
  ║ ██╔══██║██╔══██╗██   ██║ ╚════██║ ██║╚██╗██║ ██║   ██║ ║
  ║ ██║  ██║██║  ██║╚█████╔╝      ██║ ██║ ╚████║ ╚██████╔╝ ║
  ║ ╚═╝  ╚═╝╚═╝  ╚═╝ ╚════╝       ╚═╝ ╚═╝  ╚═══╝  ╚═════╝  ║
  ╚═════════════════════════════════════════ [ DEV TAG ] ══╝
*/

// MARK: ╔══ [ Quotely ] ═════════╗
// MARK: ║ InspirationView.swift  ║
// MARK: ╚════════════════════════╝

import SwiftUI

// MARK: ╔═══[ TASK 1.6 / #408 Tab für Inspirationen hinzufügen ]═══╗
// MARK: ║ Inspirationsansicht als dritter Tab mit vorbereitetem UI ║
// MARK: ╚══════════════════════════════════════════════════════════╝

struct InspirationView: View {

    private let inspirations = [
        ("mountain.2.fill", "Adventure"),
        ("sun.max.fill", "Clarity"),
        ("leaf.fill", "Growth"),
        ("sparkles", "Creativity"),
        ("figure.hiking", "Momentum")
    ]

    private let columns = [
        // Adaptive Grid Spalten verteilen quadratische Karten automatisch je nach Breite
        GridItem(.adaptive(minimum: 155, maximum: 260), spacing: 14)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Daily inspiration")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.white)

                    Text("Visual moments for your next quote")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.white.opacity(0.8))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 16)
                .padding(.top, 10)

                // Platzhalter Karten für spätere Unsplash Bilder
                LazyVGrid(columns: columns, spacing: 14) {
                    ForEach(inspirations, id: \.0) { symbol, title in
                        ZStack {
                            // Verlauf erzeugt Tiefe bis echte API Bilder eingebunden werden
                            LinearGradient(
                                colors: [
                                    Color("syntaxPurple").opacity(0.82),
                                    Color("syntaxDeepPurple")
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )

                            VStack(alignment: .leading, spacing: 8) {
                                Image(systemName: symbol)
                                    .font(.system(size: 34, weight: .semibold))
                                    .foregroundStyle(.white)
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                            .padding(14)

                            Text(title)
                                .font(.headline.weight(.semibold))
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                            .padding(14)
                        }
                        .frame(maxWidth: .infinity)
                        // Quadratisches Verhältnis verhindert zu hohe Karten auf schmalen Displays
                        .aspectRatio(1, contentMode: .fit)
                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 20, style: .continuous)
                                .stroke(.white.opacity(0.2), lineWidth: 1)
                        )
                        .shadow(color: .black.opacity(0.12), radius: 10, x: 0, y: 6)
                    }
                }
                .padding(16)
            }
            .background(
                LinearGradient(
                    colors: [
                        Color("syntaxDeepPurple"),
                        Color("syntaxPurple").opacity(0.8),
                        Color("syntaxGray")
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
            )
            .navigationTitle("Inspiration")
            .navigationBarTitleDisplayMode(.large)
            // Erzwingt helle Toolbar Inhalte damit der Titel auf dunklem Hintergrund sichtbar bleibt
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbarBackground(.hidden, for: .navigationBar)
            // Diese View bleibt unabhängig vom Gerätemodus im Dark Appearance Stil
            .preferredColorScheme(.dark)
        }
    }
}

#Preview {
    InspirationView()
}
