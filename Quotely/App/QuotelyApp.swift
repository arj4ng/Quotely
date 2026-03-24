// Quotely/ App/ QuotelyApp.swift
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

// MARK: ╔══ [ Quotely ] ═══╗
// MARK: ║ QuotelyApp.swift ║
// MARK: ╚══════════════════╝

import SwiftUI

// MARK: ╔═══[ Settings Tab ]═══════════════════════════════════╗
// MARK: ║ Quote, Category, Inspiration und Settings in TabView ║
// MARK: ╚══════════════════════════════════════════════════════╝

@main
struct QuotelyApp: App {
    
    var body: some Scene {
        WindowGroup {
            // TabView mit vier Bereichen für Quote Kategorien Inspiration und Settings
            TabView {
                QuoteView()
                    .tabItem {
                        Label("Quote", systemImage: "quote.bubble")
                    }

                CategoryView()
                    .tabItem {
                        Label("Categories", systemImage: "square.grid.2x2")
                    }

                InspirationView()
                    .tabItem {
                        Label("Inspiration", systemImage: "photo.on.rectangle")
                    }

                SettingsView()
                    .tabItem {
                        Label("Settings", systemImage: "gearshape")
                    }
            }
        }
    }

}
