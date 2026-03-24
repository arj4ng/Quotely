// Quotely/ Core/ Models/ InspirationPhotoItem.swift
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
// MARK: ║ InspirationPhotoItem.swift ║
// MARK: ╚════════════════════════════╝

import Foundation
import CoreGraphics

// MARK: ╔═══[ Inspiration Logik ]════════════╗
// MARK: ║ Bild Daten für Inspirationskacheln ║
// MARK: ╚════════════════════════════════════╝

struct InspirationPhotoItem: Identifiable {
    let id = UUID()
    let imageURL: URL
    let aspectRatio: CGFloat

    // Erzeugt nur Einträge mit gültiger URL und berechnet ein stabiles Kartenverhältnis
    init?(photo: UnsplashPhoto) {
        guard let imageURL = URL(string: photo.urls.small),
              !photo.urls.small.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return nil
        }

        self.imageURL = imageURL
        let ratios: [CGFloat] = [0.78, 0.9, 1, 1.12, 1.25]
        let ratioIndex = abs(photo.id.hashValue) % ratios.count
        aspectRatio = ratios[ratioIndex]
    }

    // Fallback für öffentliche Bildquelle mit kontrollierter Bildgröße
    init?(urlString: String, idSeed: String) {
        guard let imageURL = URL(string: urlString),
              !urlString.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return nil
        }

        self.imageURL = imageURL
        let ratios: [CGFloat] = [0.78, 0.9, 1, 1.12, 1.25]
        let ratioIndex = abs(idSeed.hashValue) % ratios.count
        aspectRatio = ratios[ratioIndex]
    }
}
