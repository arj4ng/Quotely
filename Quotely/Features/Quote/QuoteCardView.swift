// Quotely/ Features/ Quote/ QuoteCardView.swift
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

// MARK: ╔══ [ Quotely ] ═════════════╗
// MARK: ║ QuoteCardView.swift        ║
// MARK: ╚════════════════════════════╝

import SwiftUI

// MARK: ╔═══[ Shared UI Komponenten ]═══════════════════╗
// MARK: ║  Visuelle Darstellung eines einzelnen Quotes  ║
// MARK: ╚═══════════════════════════════════════════════╝

struct QuoteCardView: View {
    let quote: Quote

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "quote.opening")
                .font(.system(size: 44, weight: .semibold))
                .foregroundStyle(.white.opacity(0.95))

            Text("\"\(quote.text)\"")
                .font(.title2.weight(.semibold))
                .multilineTextAlignment(.center)
                .foregroundStyle(.white)
                .padding(.horizontal, 24)

            Text("– \(quote.author)")
                .font(.headline)
                .foregroundStyle(.white.opacity(0.82))
        }
        .padding(28)
        .background(.white.opacity(0.14))
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .stroke(.white.opacity(0.2), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.16), radius: 20, x: 0, y: 8)
    }
}
