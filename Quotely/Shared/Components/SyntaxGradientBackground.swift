// Quotely/ Shared/ Components/ SyntaxGradientBackground.swift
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

// MARK: ╔══ [ Quotely ] ═══════════════════════╗
// MARK: ║ SyntaxGradientBackground.swift       ║
// MARK: ╚══════════════════════════════════════╝

import SwiftUI

// MARK: ╔═══[ Shared UI Komponenten ]═════════════════════════╗
// MARK: ║ Einheitlicher App Hintergrund für alle Hauptscreens ║
// MARK: ╚═════════════════════════════════════════════════════╝

struct SyntaxGradientBackground: View {

    var body: some View {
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
    }
}
