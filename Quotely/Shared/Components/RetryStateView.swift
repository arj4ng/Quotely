// Quotely/ Shared/ Components/ RetryStateView.swift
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
// MARK: ║ RetryStateView.swift           ║
// MARK: ╚════════════════════════════════╝

import SwiftUI

// MARK: ╔═══[ Shared UI Komponenten ]═══════════════════════╗
// MARK: ║ Wiederverwendbarer Fehlerzustand mit Retry Aktion ║
// MARK: ╚═══════════════════════════════════════════════════╝

struct RetryStateView: View {
    let message: String
    let retryAction: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Text(message)
                .font(.headline)
                .foregroundStyle(.white)

            Button("Retry", action: retryAction)
                .buttonStyle(.borderedProminent)
        }
    }
}
