// Quotely/ Core/ Services/ SyntaxAPIService.swift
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
// MARK: ║ SyntaxAPIService.swift ║
// MARK: ╚════════════════════════╝

import Foundation

// MARK: ╔═══[ Syntax API anbinden ]══════════════════════════╗
// MARK: ║ Service für Quote und Category Calls an Syntax API ║
// MARK: ╚════════════════════════════════════════════════════╝

enum SyntaxAPIError: Error {
    case invalidURL
    case badResponse
    case emptyResult
}

struct SyntaxAPIService {

    // Dev Session akzeptiert temporär das fehlerhafte Zertifikat nur für die Syntax API Domain
    private let session: URLSession = {
        URLSession(
            configuration: .default,
            delegate: SyntaxAPITrustDelegate(),
            delegateQueue: nil
        )
    }()

    // Lädt ein zufälliges Quote über limit 1 mit optionalen Filtern
    func fetchRandomQuote(language: String? = nil, category: String? = nil) async throws -> Quote {
        guard var components = URLComponents(string: "https://api.syntax-institut.de/quotes") else {
            throw SyntaxAPIError.invalidURL
        }
        var queryItems: [URLQueryItem] = [
            URLQueryItem(name: "limit", value: "1"),
            URLQueryItem(name: "nonce", value: String(Int(Date().timeIntervalSince1970 * 1000)))
        ]
        if let language {
            queryItems.append(URLQueryItem(name: "language", value: language))
        }
        if let category {
            queryItems.append(URLQueryItem(name: "category", value: category))
        }
        components.queryItems = queryItems

        guard let url = components.url else {
            throw SyntaxAPIError.invalidURL
        }

        var request = URLRequest(url: url)
        request.cachePolicy = .reloadIgnoringLocalCacheData

        let (data, response) = try await session.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw SyntaxAPIError.badResponse
        }

        let quotes = try JSONDecoder().decode([Quote].self, from: data)
        guard let first = quotes.first else {
            throw SyntaxAPIError.emptyResult
        }
        return first
    }

    // Lädt alle verfügbaren Kategorien als String Liste
    func fetchCategories() async throws -> [String] {
        guard let url = URL(string: "https://api.syntax-institut.de/categories") else {
            throw SyntaxAPIError.invalidURL
        }

        let (data, response) = try await session.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw SyntaxAPIError.badResponse
        }

        return try JSONDecoder().decode([String].self, from: data)
    }
}

private final class SyntaxAPITrustDelegate: NSObject, URLSessionDelegate {

    // Umgeht SSL Trust nur für api.syntax-institut.de bis das Zertifikat serverseitig gefixt ist
    func urlSession(
        _ session: URLSession,
        didReceive challenge: URLAuthenticationChallenge,
        completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void
    ) {
        let isServerTrust = challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodServerTrust
        let isSyntaxHost = challenge.protectionSpace.host == "api.syntax-institut.de"

        if isServerTrust, isSyntaxHost, let trust = challenge.protectionSpace.serverTrust {
            completionHandler(.useCredential, URLCredential(trust: trust))
            return
        }

        completionHandler(.performDefaultHandling, nil)
    }
}
