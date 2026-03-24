// Quotely/ Features/ Quote/ QuoteView.swift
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
// MARK: ║  QuoteView.swift  ║
// MARK: ╚═══════════════════╝

import SwiftUI

// MARK: ╔═══[ TASK 1.4 / #406 View vorbereiten ]═══════╗
// MARK: ║ Startansicht mit geladenem Zitat aus der API ║
// MARK: ╚══════════════════════════════════════════════╝

struct QuoteView: View {

    @StateObject private var viewModel = QuoteViewModel()
    @AppStorage("app_language_filter") private var appLanguageRaw = AppLanguageFilter.all.rawValue
    private let fixedCategory: String?

    init(initialCategory: String? = nil) {
        fixedCategory = initialCategory
    }

    private var selectedLanguage: AppLanguageFilter {
        AppLanguageFilter(rawValue: appLanguageRaw) ?? .all
    }

    var body: some View {
        ZStack {
            SyntaxGradientBackground()

            ScrollView {
                VStack {
                    if viewModel.isLoading {
                        ProgressView()
                            .tint(.white)
                    } else if let loadingError = viewModel.errorMessage {
                        RetryStateView(message: loadingError) {
                            Task {
                                await viewModel.loadQuote(
                                    force: true,
                                    language: selectedLanguage,
                                    fixedCategory: fixedCategory
                                )
                            }
                        }
                        .padding(.horizontal, 24)
                    } else if let quote = viewModel.quote {
                        QuoteCardView(quote: quote)
                            .padding(.horizontal, 24)
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(minHeight: UIScreen.main.bounds.height * 0.72)
            }
        }
        .preferredColorScheme(.dark)
        // Lädt beim Öffnen ein Quote basierend auf der globalen Sprache
        .task {
            await viewModel.loadQuote(force: false, language: selectedLanguage, fixedCategory: fixedCategory)
        }
        .refreshable {
            await viewModel.refreshQuote(language: selectedLanguage, fixedCategory: fixedCategory)
        }
        // Reagiert auf Spracheinstellungen ohne dass die View neu geöffnet werden muss
        .onChange(of: appLanguageRaw) { _, _ in
            Task {
                await viewModel.loadQuote(force: true, language: selectedLanguage, fixedCategory: fixedCategory)
            }
        }
    }
}

#Preview {
    QuoteView()
}
