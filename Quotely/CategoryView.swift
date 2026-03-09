// Quotely/ Quotely/ CategoryView.swift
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

// MARK: ╔══ [ Quotely ] ═══════╗
// MARK: ║  CategoryView.swift  ║
// MARK: ╚══════════════════════╝

import SwiftUI

// MARK: ╔═══[ TASK 1.5 / #407 Tab für Kategorien hinzufügen ]═══╗
// MARK: ║ Kategorien im 2 Spalten Grid mit Dummy Daten anzeigen ║
// MARK: ╚═══════════════════════════════════════════════════════╝

struct CategoryView: View {

    private let categories = [
        ("motivation", "bolt.heart.fill"),
        ("life", "globe.europe.africa.fill"),
        ("love", "heart.fill"),
        ("wisdom", "brain.head.profile"),
        ("success", "trophy.fill"),
        ("happiness", "face.smiling.fill"),
        ("courage", "flame.fill"),
        ("friendship", "person.2.fill"),
        ("education", "book.fill"),
        ("future", "sparkles")
    ]

    private let columns = [
        // Adaptive Grid Spalten passen die Kartenanzahl an die verfügbare Breite an
        GridItem(.adaptive(minimum: 150, maximum: 220), spacing: 12)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Choose your mood")
                        .font(.largeTitle.weight(.bold))
                        .foregroundStyle(.white)

                    Text("Find quotes by category")
                        .font(.subheadline.weight(.medium))
                        .foregroundStyle(.white.opacity(0.8))
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 16)
                .padding(.top, 10)

                // Grid mit modernen Karten für Kategorien
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(categories, id: \.0) { category, symbol in
                        ZStack {
                            // Verlauf sorgt für gute Lesbarkeit von Icon und Text auf jeder Karte
                            LinearGradient(
                                colors: [
                                    Color("syntaxPurple").opacity(0.85),
                                    Color("syntaxDeepPurple")
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )

                            VStack(alignment: .leading, spacing: 8) {
                                Image(systemName: symbol)
                                    .font(.system(size: 30, weight: .semibold))
                                    .foregroundStyle(.white)
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                            .padding(14)

                            Text(category.capitalized)
                                .font(.headline.weight(.semibold))
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                            .padding(14)
                        }
                        .frame(maxWidth: .infinity)
                        // Einheitliches Seitenverhältnis hält das Kartenlayout auf allen Geräten stabil
                        .aspectRatio(1.22, contentMode: .fit)
                        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .stroke(.white.opacity(0.2), lineWidth: 1)
                        )
                        .shadow(color: .black.opacity(0.18), radius: 12, x: 0, y: 7)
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
            .navigationTitle("Categories")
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
    CategoryView()
}
