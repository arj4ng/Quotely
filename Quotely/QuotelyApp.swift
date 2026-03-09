// Quotely/ Quotely/ QuotelyApp.swift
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

// MARK: ╔═══[ TASK 1.6 / #408 Tab für Inspirationen hinzufügen ]═══════╗
// MARK: ║ QuoteView CategoryView und InspirationView in TabView zeigen ║
// MARK: ╚══════════════════════════════════════════════════════════════╝

@main
struct QuotelyApp: App {
    
    var body: some Scene {
        WindowGroup {
            // TabView mit drei Bereichen für Quote Kategorien und Inspiration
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
            }
        }
    }

}
