// Quotely/ Core/ Models/ AppLanguageFilter.swift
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

// MARK: ╔══ [ Quotely ] ═══════════════╗
// MARK: ║ AppLanguageFilter.swift      ║
// MARK: ╚══════════════════════════════╝

import Foundation

// MARK: ╔═══[ Syntax Quote Spracheinstellung ]════╗
// MARK: ║   Gemeinsames Modell für Sprachfilter   ║
// MARK: ╚═════════════════════════════════════════╝

enum AppLanguageFilter: String, CaseIterable, Identifiable {
    case all = "ALL"
    case en = "EN"
    case de = "DE"

    var id: String { rawValue }

    var title: String { rawValue }

    var apiValue: String? {
        self == .all ? nil : rawValue
    }
}
