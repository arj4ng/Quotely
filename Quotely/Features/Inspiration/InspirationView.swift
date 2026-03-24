// Quotely/ Features/ Inspiration/ InspirationView.swift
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
// MARK: ║ InspirationView.swift  ║
// MARK: ╚════════════════════════╝

import SwiftUI

// MARK: ╔═══[ TASK 1.6 / #408 Tab für Inspirationen hinzufügen ]═══╗
// MARK: ║ Inspirationsansicht als dritter Tab mit vorbereitetem UI ║
// MARK: ╚══════════════════════════════════════════════════════════╝

struct InspirationView: View {

    @StateObject private var viewModel = InspirationViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: 18) {
                        Text("Daily inspiration")
                            .font(.largeTitle.weight(.bold))
                            .foregroundStyle(.white)

                        Text("Visual moments for your next quote")
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(.white.opacity(0.8))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .padding(.top, 10)

                    if viewModel.isLoading {
                        ProgressView()
                            .tint(.white)
                            .padding(.top, 40)
                    } else if let loadingError = viewModel.errorMessage {
                        RetryStateView(message: loadingError) {
                            Task {
                                await viewModel.retry()
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 40)
                    } else {
                        // Masonry Layout verteilt unterschiedlich hohe Karten platzsparend auf zwei Spalten
                        HStack(alignment: .top, spacing: 14) {
                            LazyVStack(spacing: 14) {
                                ForEach(viewModel.leftColumnItems) { item in
                                    inspirationCard(item: item)
                                }
                            }

                            LazyVStack(spacing: 14) {
                                ForEach(viewModel.rightColumnItems) { item in
                                    inspirationCard(item: item)
                                }
                            }
                        }
                        .padding(16)

                        if viewModel.isLoadingMore {
                            ProgressView()
                                .tint(.white)
                                .padding(.bottom, 16)
                        }
                    }
                }
                .frame(maxWidth: .infinity)
            }
            .background(
                SyntaxGradientBackground()
            )
            .navigationTitle("Inspiration")
            .navigationBarTitleDisplayMode(.large)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbarBackground(.hidden, for: .navigationBar)
            // Diese View bleibt unabhängig vom Gerätemodus im Dark Appearance Stil
            .preferredColorScheme(.dark)
            // Triggert Nachladen nur bei echter Nähe zum Listenende und entkoppelt es von onAppear
            .onScrollGeometryChange(
                for: Bool.self,
                of: { geometry in
                    let preloadDistance: CGFloat = 240
                    let threshold = max(0, geometry.contentSize.height - geometry.containerSize.height - preloadDistance)
                    return geometry.contentOffset.y > threshold && geometry.contentOffset.y > 0
                },
                action: { wasNearBottom, isNearBottom in
                    guard !wasNearBottom, isNearBottom else { return }
                    Task {
                        await viewModel.loadMore()
                    }
                }
            )
            .task {
                await viewModel.loadInitial()
            }
            .refreshable {
                await viewModel.refresh()
            }
        }
    }

    @ViewBuilder
    private func inspirationCard(item: InspirationPhotoItem) -> some View {
        InspirationCardView(item: item) {
            viewModel.removeFailedPhoto(with: item.id)
        }
    }
}

#Preview {
    InspirationView()
}
