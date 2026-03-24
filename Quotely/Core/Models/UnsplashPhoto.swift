// Quotely/ Core/ Models/ UnsplashPhoto.swift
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

// MARK: ╔══ [ Quotely ] ══════╗
// MARK: ║ UnsplashPhoto.swift ║
// MARK: ╚═════════════════════╝

import Foundation

// MARK: ╔═══[ Unsplash Datenmodell ]════════════════════════════════╗
// MARK: ║ Modell für die benötigten Felder aus der Unsplash Antwort ║
// MARK: ╚═══════════════════════════════════════════════════════════╝

struct UnsplashPhoto: Codable, Identifiable {
    let id: String
    let altDescription: String?
    let urls: PhotoURLs

    enum CodingKeys: String, CodingKey {
        case id
        case altDescription = "alt_description"
        case urls
    }
}

struct PhotoURLs: Codable {
    let small: String
}
