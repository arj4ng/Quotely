// Quotely/ Features/ Inspiration/ InspirationCardView.swift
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

// MARK: ╔══ [ Quotely ] ═════════════════╗
// MARK: ║ InspirationCardView.swift      ║
// MARK: ╚════════════════════════════════╝

import SwiftUI

// MARK: ╔═══[ Shared UI Komponenten ]═══════════════════════════╗
// MARK: ║ Wiederverwendbare Inspirationskachel für Masonry Grid ║
// MARK: ╚═══════════════════════════════════════════════════════╝

struct InspirationCardView: View {
    let item: InspirationPhotoItem
    let onImageFailure: () -> Void
    @State private var didReportFailure = false

    var body: some View {
        ZStack {
            // Basis Verlauf zeigt statt leerem Kasten einen klaren Fallback
            LinearGradient(
                colors: [
                    Color("syntaxPurple").opacity(0.82),
                    Color("syntaxDeepPurple")
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            AsyncImage(url: item.imageURL) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .tint(.white)
                case let .success(image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    Color.clear
                        .onAppear {
                            notifyFailureOnce()
                        }
                @unknown default:
                    Color.clear
                        .onAppear {
                            notifyFailureOnce()
                        }
                }
            }
        }
        .frame(maxWidth: .infinity)
        .aspectRatio(item.aspectRatio, contentMode: .fit)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(.white.opacity(0.2), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.12), radius: 10, x: 0, y: 6)
    }

    // Meldet Fehler nur einmal damit eine Kachel nicht mehrfach entfernt wird
    private func notifyFailureOnce() {
        if didReportFailure { return }
        didReportFailure = true
        onImageFailure()
    }
}
