// Quotely/ Quotely/ QuoteView.swift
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

// MARK: ╔══ [ Quotely ] ════╗
// MARK: ║  QuoteView.swift  ║
// MARK: ╚═══════════════════╝

import SwiftUI

// MARK: ╔═══[ TASK 1.4 / #406 View vorbereiten ]══════════╗
// MARK: ║ Startansicht mit Dummy Zitat für den App Launch ║
// MARK: ╚═════════════════════════════════════════════════╝

struct QuoteView: View {

    // Dummy Daten, bis die echten API Daten geladen werden
    private let quoteText = "You either die a hero or live long enough to see yourself become the villain"
    private let quoteAuthor = "Harvey Dent, The Dark Knight"

    var body: some View {
        // Hintergrund mit zentrierter Quote Card
        ZStack {
            // Einheitlicher App Verlauf für konsistenten Look mit den anderen Tabs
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

            // Hauptinhalt: Icon, Zitattext und Autor in vertikaler Anordnung
            VStack(spacing: 24) {
                Image(systemName: "quote.opening")
                    .font(.system(size: 44, weight: .semibold))
                    .foregroundStyle(.white.opacity(0.95))

                // Dynamischer Text mit Dummy Zitat
                Text("\"\(quoteText)\"")
                    .font(.title2.weight(.semibold))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 24)

                // Autor Zeile zum aktuell gezeigten Zitat
                Text("– \(quoteAuthor)")
                    .font(.headline)
                    .foregroundStyle(.white.opacity(0.82))
            }
            // Kartenstil für bessere Lesbarkeit vor dem Verlauf
            .padding(28)
            .background(.white.opacity(0.14))
            .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(.white.opacity(0.2), lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.16), radius: 20, x: 0, y: 8)
            .padding(.horizontal, 24)
        }
        .preferredColorScheme(.dark)
    }
}

// Preview zur schnellen UI Kontrolle in Xcode
#Preview {
    QuoteView()
}
