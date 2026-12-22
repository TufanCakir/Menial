//
//  MenialTheme.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

enum MenialTheme {

    // MARK: - Colors

    static let graphite = Color(red: 0.095, green: 0.11, blue: 0.13)
    static let silver = Color(red: 0.75, green: 0.80, blue: 0.88)
    static let cobalt = Color(red: 0.02, green: 0.30, blue: 0.95)
    static let highlight = Color(red: 0.95, green: 0.97, blue: 1)

    static let accent = cobalt.mix(with: highlight, by: 0.43)
    static let console = graphite.mix(with: .black, by: 0.55)
    static let border = silver.opacity(0.35)

    // MARK: - Background

    static let wallpaper = LinearGradient(
        colors: [console, graphite, console],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    static let silverLight = [
        silver.opacity(0.32),
        silver.opacity(0.08),
        .clear,
    ]

    static let blueLight = [
        cobalt.opacity(0.58),
        cobalt.opacity(0.14),
        .clear,
    ]

    static let vignette = [
        Color.clear,
        .black.opacity(0.38),
    ]
}
