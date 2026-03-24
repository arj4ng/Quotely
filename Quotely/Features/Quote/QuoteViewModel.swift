// Quotely/ Features/ Quote/ QuoteViewModel.swift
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
// MARK: ║ QuoteViewModel.swift       ║
// MARK: ╚════════════════════════════╝

import Foundation

// MARK: ╔═══[ Quote Logik ]═════════════════════════╗
// MARK: ║ Netzwerk und Zustandslogik für Quote View ║
// MARK: ╚═══════════════════════════════════════════╝

@MainActor
final class QuoteViewModel: ObservableObject {

    @Published var quote: Quote?
    @Published var isLoading = false
    @Published var errorMessage: String?
    private let apiService = SyntaxAPIService()

    func loadQuote(force: Bool, language: AppLanguageFilter, fixedCategory: String?) async {
        if isLoading { return }
        if quote != nil && !force { return }

        isLoading = true
        errorMessage = nil

        do {
            quote = try await fetchQuoteWithRetry(language: language, fixedCategory: fixedCategory)
        } catch is CancellationError {
            // ignore cancellation when view lifecycle interrupts request
        } catch {
            errorMessage = "Could not load quote"
        }

        isLoading = false
    }

    func refreshQuote(language: AppLanguageFilter, fixedCategory: String?) async {
        do {
            let newQuote = try await fetchQuoteWithRetry(language: language, fixedCategory: fixedCategory)
            quote = newQuote
            errorMessage = nil
        } catch is CancellationError {
            // keep current quote when pull refresh is cancelled
        } catch {
            // keep current quote visible instead of forcing error view
        }
    }

    private func fetchQuoteWithRetry(language: AppLanguageFilter, fixedCategory: String?) async throws -> Quote {
        do {
            return try await apiService.fetchRandomQuote(
                language: language.apiValue,
                category: fixedCategory
            )
        } catch {
            try await Task.sleep(nanoseconds: 250_000_000)
            return try await apiService.fetchRandomQuote(
                language: language.apiValue,
                category: fixedCategory
            )
        }
    }
}
