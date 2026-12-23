//
//  OnboardingView.swift
//  Menial
//
//  Created by Tufan Cakir on 22.12.26.
//

import SwiftUI

struct OnboardingView: View {

    @AppStorage("hasCompletedOnboarding")
    private var hasCompletedOnboarding = false

    @AppStorage("appLanguage")
    private var appLanguage = "system"

    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion

    @State private var isVisible = false

    var body: some View {

        ZStack {

            MenialBackground()

            ViewThatFits(in: .vertical) {

                content

                ScrollView {
                    content
                }
                .scrollIndicators(.hidden)
            }
            .frame(maxWidth: 480)
            .padding(.horizontal, 28)
        }
        .overlay(alignment: .topTrailing) {
            languageMenu
                .padding()
        }
        .tint(MenialTheme.accent)
        .onAppear {
            withAnimation(
                reduceMotion ? nil : .smooth(duration: 0.6)
            ) {
                isVisible = true
            }
        }
    }

    private var content: some View {

        VStack(spacing: 40) {

            Spacer(minLength: 56)

            header

            features

            Spacer(minLength: 20)

            startButton
        }
        .padding(.bottom, 24)
        .opacity(isVisible ? 1 : 0)
        .offset(y: isVisible || reduceMotion ? 0 : 20)
    }

    private var header: some View {

        VStack(spacing: 12) {

            Image(.menialLogo)
                .resizable()
                .scaledToFit()
                .frame(width: 200)

            Text(verbatim: "Menial")
                .font(.system(size: 42, weight: .bold))
                .foregroundStyle(MenialTheme.highlight)
        }
        .multilineTextAlignment(.center)
    }

    private var features: some View {

        VStack(alignment: .leading, spacing: 28) {

            feature(
                symbol: "square.grid.2x2",
                title: "Discover",
                description: "Explore components."
            )

            feature(
                symbol: "magnifyingglass",
                title: "Search",
                description: "Find the code you need."
            )

            feature(
                symbol: "doc.on.doc",
                title: "Copy",
                description: "Use it in your own projects."
            )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func feature(
        symbol: String,
        title: LocalizedStringKey,
        description: LocalizedStringKey
    ) -> some View {

        HStack(spacing: 20) {

            Image(systemName: symbol)
                .font(.title2)
                .foregroundStyle(MenialTheme.accent)
                .frame(width: 36)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 5) {

                Text(title)
                    .font(.headline)
                    .foregroundStyle(MenialTheme.highlight)

                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(MenialTheme.silver)
            }
        }
        .accessibilityElement(children: .combine)
    }

    private var startButton: some View {

        Button {
            hasCompletedOnboarding = true
        } label: {

            Text("Get Started")
                .font(.headline)
                .foregroundStyle(MenialTheme.accent)
                .frame(maxWidth: .infinity)
                .padding()
                .menialSurface()
                .contentShape(
                    RoundedRectangle(cornerRadius: 16)
                )
        }
        .buttonStyle(.plain)
    }

    private var languageMenu: some View {

        Menu {

            Picker("Language", selection: $appLanguage) {

                Text("System")
                    .tag("system")

                Text("English")
                    .tag("en")

                Text("German")
                    .tag("de")
            }

        } label: {

            Image(systemName: "globe")
                .font(.title2)
                .foregroundStyle(MenialTheme.accent)
                .frame(width: 44, height: 44)
        }
        .menuStyle(.borderlessButton)
        .accessibilityLabel("Language")
    }
}

#Preview {
    OnboardingView()
        .preferredColorScheme(.dark)
}
