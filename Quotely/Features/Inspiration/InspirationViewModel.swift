// Quotely/ Features/ Inspiration/ InspirationViewModel.swift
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

// MARK: ╔══ [ Quotely ] ═════════════════╗
// MARK: ║ InspirationViewModel.swift     ║
// MARK: ╚════════════════════════════════╝

import Foundation
import CoreGraphics

// MARK: ╔═══[ Inspiration Logik entkoppeln ]═══════════════╗
// MARK: ║ Netzwerk Masonry und Fehlerlogik für Inspiration ║
// MARK: ╚══════════════════════════════════════════════════╝

@MainActor
final class InspirationViewModel: ObservableObject {

    @Published var photoItems: [InspirationPhotoItem] = [] {
        didSet {
            rebuildMasonryColumns()
        }
    }
    @Published private(set) var leftColumnItems: [InspirationPhotoItem] = []
    @Published private(set) var rightColumnItems: [InspirationPhotoItem] = []
    @Published var isLoading = false
    @Published var isLoadingMore = false
    @Published var isRefreshing = false
    @Published var errorMessage: String?
    private let unsplashService = UnsplashService()
    private var lastLoadMoreAt = Date.distantPast

    func loadInitial() async {
        if !photoItems.isEmpty { return }

        isLoading = true
        errorMessage = nil

        do {
            photoItems = try await fetchInspirationsWithFallback(count: 10)
            errorMessage = nil
        } catch {
            errorMessage = "Could not load inspiration photos"
        }

        isLoading = false
    }

    func loadMore() async {
        if isLoadingMore || isLoading { return }
        if isRefreshing { return }
        if photoItems.isEmpty { return }
        if Date().timeIntervalSince(lastLoadMoreAt) < 1.5 { return }

        isLoadingMore = true
        do {
            let mappedItems = try await fetchInspirationsWithFallback(count: 8)
            if !mappedItems.isEmpty {
                photoItems.append(contentsOf: mappedItems)
                lastLoadMoreAt = Date()
            }
        } catch {
            // ignore load more errors to keep current content visible
        }
        isLoadingMore = false
    }

    func refresh() async {
        if isLoading { return }

        errorMessage = nil
        isLoadingMore = false
        isRefreshing = true
        defer { isRefreshing = false }

        do {
            let mappedItems = try await fetchInspirationsWithFallback(count: 10)

            if mappedItems.isEmpty {
                errorMessage = "Could not refresh inspiration photos"
                return
            }

            photoItems = mappedItems
            errorMessage = nil
        } catch is CancellationError {
            // keep current photos visible when refresh is cancelled
        } catch {
            errorMessage = "Could not refresh inspiration photos"
        }
    }

    func retry() async {
        if photoItems.isEmpty {
            await loadInitial()
        } else {
            await refresh()
        }
    }

    func removeFailedPhoto(with id: UUID) {
        photoItems.removeAll { $0.id == id }
    }

    // Berechnet linke und rechte Spalte nur bei Datenänderung statt bei jedem Body Render
    private func rebuildMasonryColumns() {
        var left: [InspirationPhotoItem] = []
        var right: [InspirationPhotoItem] = []
        var leftHeight: CGFloat = 0
        var rightHeight: CGFloat = 0

        for item in photoItems {
            let estimatedHeight = 1 / item.aspectRatio
            if leftHeight <= rightHeight {
                left.append(item)
                leftHeight += estimatedHeight
            } else {
                right.append(item)
                rightHeight += estimatedHeight
            }
        }
        leftColumnItems = left
        rightColumnItems = right
    }

    // Nutzt primär Unsplash API und fällt bei Fehlern auf öffentliche Unsplash Query URLs zurück
    private func fetchInspirationsWithFallback(count: Int) async throws -> [InspirationPhotoItem] {
        do {
            let fetched = try await unsplashService.fetchInspirations(count: count, query: "quotes")
            let mapped = fetched.compactMap { InspirationPhotoItem(photo: $0) }
            if !mapped.isEmpty { return mapped }
        } catch {
            // fallback below
        }

        let fallback = makePublicQuoteFallback(count: count)
        if fallback.isEmpty {
            throw URLError(.badServerResponse)
        }
        return fallback
    }

    // Unsplash only Fallback mit öffentlichen images.unsplash.com URLs
    private func makePublicQuoteFallback(count: Int) -> [InspirationPhotoItem] {
        let unsplashPool: [String] = [
            "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
            "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee",
            "https://images.unsplash.com/photo-1472214103451-9374bd1c798e",
            "https://images.unsplash.com/photo-1469474968028-56623f02e42e",
            "https://images.unsplash.com/photo-1491553895911-0055eca6402d",
            "https://images.unsplash.com/photo-1454496522488-7a8e488e8606",
            "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
            "https://images.unsplash.com/photo-1501785888041-af3ef285b470",
            "https://images.unsplash.com/photo-1439853949127-fa647821eba0",
            "https://images.unsplash.com/photo-1451187580459-43490279c0fa",
            "https://images.unsplash.com/photo-1517486808906-6ca8b3f04846",
            "https://images.unsplash.com/photo-1447752875215-b2761acb3c5d"
        ]

        let shuffled = unsplashPool.shuffled()
        let picked = Array(shuffled.prefix(max(count, 1)))

        return picked.enumerated().compactMap { index, baseURL in
            let urlString = "\(baseURL)?auto=format&fit=crop&w=420&h=620&q=70"
            return InspirationPhotoItem(urlString: urlString, idSeed: "unsplash-\(index)-\(baseURL)")
        }
    }

}
