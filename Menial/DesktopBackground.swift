//
//  DesktopBackground.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

struct DesktopBackground: View {

    var body: some View {

        GeometryReader { geometry in

            let size = max(
                geometry.size.width,
                geometry.size.height
            )

            ZStack {

                MenialTheme.wallpaper

                // MARK: - Silver Light

                RadialGradient(
                    colors: MenialTheme.silverLight,
                    center: .topTrailing,
                    startRadius: 0,
                    endRadius: size * 0.85
                )

                // MARK: - Cobalt Reflection

                RadialGradient(
                    colors: MenialTheme.blueLight,
                    center: .bottomLeading,
                    startRadius: 0,
                    endRadius: size * 0.7
                )

                // MARK: - Depth

                RadialGradient(
                    colors: MenialTheme.vignette,
                    center: .center,
                    startRadius: size * 0.15,
                    endRadius: size * 0.8
                )
            }
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }
}

#Preview {
    DesktopBackground()
}
