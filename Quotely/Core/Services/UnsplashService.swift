// Quotely/ Core/ Services/ UnsplashService.swift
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

// MARK: ╔══ [ Quotely ] ═════════╗
// MARK: ║ UnsplashService.swift  ║
// MARK: ╚════════════════════════╝

import Foundation

// MARK: ╔═══[ Unsplash API anbinden ]═══════════════════╗
// MARK: ║ API Service zum Laden von Inspirationsbildern ║
// MARK: ╚═══════════════════════════════════════════════╝

enum UnsplashError: Error {
    case missingApiKey
    case invalidURL
    case requestFailed(statusCode: Int, message: String)
    case decodingFailed
}

struct UnsplashService {

    // Baut den Request mit Query Parametern und Unsplash Access Key
    func fetchInspirations(count: Int = 10, query: String = "quotes") async throws -> [UnsplashPhoto] {
        let accessKey = AppConfig.unsplashAccessKey
        guard !accessKey.isEmpty else {
            throw UnsplashError.missingApiKey
        }

        var components = URLComponents(string: "https://api.unsplash.com/photos/random")
        components?.queryItems = [
            URLQueryItem(name: "count", value: String(count)),
            URLQueryItem(name: "query", value: query),
            URLQueryItem(name: "orientation", value: "portrait")
        ]

        guard let url = components?.url else {
            throw UnsplashError.invalidURL
        }

        var request = URLRequest(url: url)
        request.timeoutInterval = 15
        request.cachePolicy = .reloadIgnoringLocalCacheData
        // Unsplash empfiehlt Authorization Header statt client_id im Query String
        request.setValue("Client-ID \(accessKey)", forHTTPHeaderField: "Authorization")
        request.setValue("v1", forHTTPHeaderField: "Accept-Version")

        let (data, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            let responseCode = (response as? HTTPURLResponse)?.statusCode ?? -1
            let responseMessage = String(data: data, encoding: .utf8) ?? "Unknown error"
            throw UnsplashError.requestFailed(statusCode: responseCode, message: responseMessage)
        }

        do {
            return try JSONDecoder().decode([UnsplashPhoto].self, from: data)
        } catch {
            throw UnsplashError.decodingFailed
        }
    }
}
