// Quotely/ Features/ Category/ CategoryViewModel.swift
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

// MARK: ╔══ [ Quotely ] ══════════╗
// MARK: ║ CategoryViewModel.swift ║
// MARK: ╚═════════════════════════╝

import Foundation

// MARK: ╔═══[ Category Logik ]═════════════════════════╗
// MARK: ║ Netzwerk und Zustandslogik für Category View ║
// MARK: ╚══════════════════════════════════════════════╝

@MainActor
final class CategoryViewModel: ObservableObject {

    @Published var categories: [String] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    private let apiService = SyntaxAPIService()

    func loadCategories(force: Bool) async {
        if isLoading { return }
        if !categories.isEmpty && !force { return }

        isLoading = true
        errorMessage = nil

        do {
            categories = try await fetchCategoriesWithRetry()
        } catch is CancellationError {
            // ignore cancellation when view lifecycle interrupts request
        } catch {
            errorMessage = "Could not load categories"
        }

        isLoading = false
    }

    func refreshCategories() async {
        do {
            let fresh = try await fetchCategoriesWithRetry()
            categories = fresh
            errorMessage = nil
        } catch is CancellationError {
            // keep current categories when pull refresh is cancelled
        } catch {
            // keep current categories visible instead of forcing error view
        }
    }

    private func fetchCategoriesWithRetry() async throws -> [String] {
        do {
            return try await apiService.fetchCategories()
        } catch {
            try await Task.sleep(nanoseconds: 250_000_000)
            return try await apiService.fetchCategories()
        }
    }
}
