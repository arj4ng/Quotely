// Quotely/ Features/ Category/ CategoryCardView.swift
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

// MARK: ╔══ [ Quotely ] ════════════════╗
// MARK: ║ CategoryCardView.swift        ║
// MARK: ╚═══════════════════════════════╝

import SwiftUI

// MARK: ╔═══[ TASK 2.5 / #000 Shared UI Komponenten ]════╗
// MARK: ║    Kategorie Kachel mit dynamischem Symbol     ║
// MARK: ╚════════════════════════════════════════════════╝

struct CategoryCardView: View {
    let category: String

    var body: some View {
        ZStack {
            // Verlauf hält Symbol und Titel auf jeder Kachel gut lesbar
            LinearGradient(
                colors: [
                    Color("syntaxPurple").opacity(0.85),
                    Color("syntaxDeepPurple")
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: symbolName)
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
        .aspectRatio(1.22, contentMode: .fit)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(.white.opacity(0.2), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.18), radius: 12, x: 0, y: 7)
    }

    private var symbolName: String {
        switch category.lowercased() {
        case "motivation": "bolt.heart.fill"
        case "life": "globe.europe.africa.fill"
        case "love": "heart.fill"
        case "wisdom": "brain.head.profile"
        case "success": "trophy.fill"
        case "happiness": "face.smiling.fill"
        case "courage": "flame.fill"
        case "friendship": "person.2.fill"
        case "education": "book.fill"
        case "future": "sparkles"
        default: "quote.bubble.fill"
        }
    }
}
