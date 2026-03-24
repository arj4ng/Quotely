// Quotely/ Features/ Settings/ SettingsView.swift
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
// MARK: ║  SettingsView.swift  ║
// MARK: ╚══════════════════════╝

import SwiftUI

// MARK: ╔═══[ App Spracheinstellung ]══════════════════════╗
// MARK: ║ Globale Spracheinstellung für Quote und Category ║
// MARK: ╚══════════════════════════════════════════════════╝

struct SettingsView: View {

    @AppStorage("app_language_filter") private var appLanguageRaw = AppLanguageFilter.all.rawValue

    private var selectedLanguage: AppLanguageFilter {
        AppLanguageFilter(rawValue: appLanguageRaw) ?? .all
    }

    var body: some View {
        NavigationStack {
            // Form nutzt native iOS Einstellungen Optik mit klaren Sektionen
            Form {
                Section("Quotes") {
                    Picker("Language", selection: Binding(
                        get: { selectedLanguage },
                        set: { appLanguageRaw = $0.rawValue }
                    )) {
                        ForEach(AppLanguageFilter.allCases) { language in
                            Text(language.title).tag(language)
                        }
                    }
                    .pickerStyle(.navigationLink)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    SettingsView()
}
