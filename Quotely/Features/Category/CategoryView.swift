// Quotely/ Features/ Category/ CategoryView.swift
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

// MARK: ╔══ [ Quotely ] ═══════╗
// MARK: ║  CategoryView.swift  ║
// MARK: ╚══════════════════════╝

import SwiftUI

// MARK: ╔═══[ TASK 1.5 / #407 Tab für Kategorien hinzufügen ]═══╗
// MARK: ║  Kategorien im 2 Spalten Grid aus der API anzeigen    ║
// MARK: ╚═══════════════════════════════════════════════════════╝

struct CategoryView: View {

    @StateObject private var viewModel = CategoryViewModel()

    private let columns = [
        // Adaptive Grid Spalten passen die Kartenanzahl an die verfügbare Breite an
        GridItem(.adaptive(minimum: 150, maximum: 220), spacing: 12)
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 0) {
                    VStack(alignment: .leading, spacing: 18) {
                        Text("Categories")
                            .font(.largeTitle.weight(.bold))
                            .foregroundStyle(.white)

                        Text("Choose your mood")
                            .font(.largeTitle.weight(.bold))
                            .foregroundStyle(.white)

                        Text("Find quotes by category")
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(.white.opacity(0.8))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .padding(.top, 10)

                    if viewModel.isLoading {
                        ProgressView()
                            .tint(.white)
                            .padding(.top, 30)
                    } else if let loadingError = viewModel.errorMessage {
                        RetryStateView(message: loadingError) {
                            Task {
                                await viewModel.loadCategories(force: true)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.top, 30)
                    } else {
                        LazyVGrid(columns: columns, spacing: 12) {
                            ForEach(viewModel.categories, id: \.self) { category in
                                NavigationLink {
                                    QuoteView(initialCategory: category)
                                } label: {
                                    CategoryCardView(category: category)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(16)
                    }
                }
                .frame(maxWidth: .infinity)
            }
            .background(
                SyntaxGradientBackground()
            )
            .toolbar(.hidden, for: .navigationBar)
            // Diese View bleibt unabhängig vom Gerätemodus im Dark Appearance Stil
            .preferredColorScheme(.dark)
            .task {
                await viewModel.loadCategories(force: false)
            }
            .refreshable {
                await viewModel.refreshCategories()
            }
        }
    }
}

#Preview {
    CategoryView()
}
