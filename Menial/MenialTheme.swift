//
//  MenialTheme.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

enum MenialTheme {
    // Grundfarben des App-Icons
    static let graphite = Color(red: 0.095, green: 0.11, blue: 0.13)
    static let silver = Color(red: 0.75, green: 0.80, blue: 0.88)
    static let cobalt = Color(red: 0.02, green: 0.30, blue: 0.95)
    static let highlight = Color(red: 0.95, green: 0.97, blue: 1)
    static let depth = Color.black

    // Abgeleitete Farben und Oberflächen
    static let accent = cobalt.mix(with: highlight, by: 0.43)
    static let console = graphite.mix(with: depth, by: 0.55)
    static let border = silver.opacity(0.35)
    static let menu = console.opacity(0.65)
    static let close = Color.red
    static let maximize = Color.green
    static let windowRadius: CGFloat = 18
    static let iconRadius: CGFloat = 28

    static let metal = LinearGradient(
        colors: [silver, highlight, silver, highlight],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    static let titleBar = LinearGradient(
        colors: [graphite.mix(with: silver, by: 0.18), graphite],
        startPoint: .top,
        endPoint: .bottom
    )
    static let wallpaper = LinearGradient(
        colors: [console, graphite, console],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    static let silverLight = [
        silver.opacity(0.32), silver.opacity(0.08), Color.clear,
    ]
    static let blueLight = [
        cobalt.opacity(0.58), cobalt.opacity(0.14), Color.clear,
    ]
    static let vignette = [Color.clear, depth.opacity(0.38)]

    static func iconBackground(for app: DesktopApp) -> LinearGradient {
        let base: Color =
            switch app {
            case .files: cobalt
            case .terminal: console
            case .browser: cobalt.mix(with: graphite, by: 0.38)
            case .settings: graphite.mix(with: silver, by: 0.28)
            }
        return LinearGradient(
            colors: [
                base.mix(with: silver, by: 0.22), base,
                base.mix(with: depth, by: 0.38),
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

extension View {
    func menialTheme() -> some View {
        self
            .tint(MenialTheme.accent)
            .foregroundStyle(MenialTheme.highlight)
            .background(MenialTheme.graphite)
            .preferredColorScheme(.dark)
    }
}
