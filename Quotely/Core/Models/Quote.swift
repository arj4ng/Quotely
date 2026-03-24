// Quotely/ Core/ Models/ Quote.swift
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
// MARK: ║    Quote.swift    ║
// MARK: ╚═══════════════════╝

import Foundation

// MARK: ╔═══[ TASK 1.3 / #405 Model erstellen ]══════════════╗
// MARK: ║ JSON Struktur für Quotes als Swift Modell abbilden ║
// MARK: ╚════════════════════════════════════════════════════╝

// Modell für einen einzelnen Quote Datensatz aus der API mit Codable
struct Quote: Codable {
    let id: String
    let text: String
    let author: String
    let category: String
    let language: String
}
