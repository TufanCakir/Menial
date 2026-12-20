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

                // MARK: - Base

                Color.black

                // MARK: - Graphite

                LinearGradient(
                    colors: [
                        Color(white: 0.02),
                        Color(white: 0.12),
                        Color(white: 0.04),
                        Color(white: 0.01),
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )

                // MARK: - Silver Light

                RadialGradient(
                    colors: [
                        .white.opacity(0.24),
                        .white.opacity(0.08),
                        .clear,
                    ],
                    center: .topTrailing,
                    startRadius: 0,
                    endRadius: size * 0.85
                )

                // MARK: - Soft Reflection

                RadialGradient(
                    colors: [
                        .white.opacity(0.14),
                        .white.opacity(0.04),
                        .clear,
                    ],
                    center: .bottomLeading,
                    startRadius: 0,
                    endRadius: size * 0.7
                )

                // MARK: - Depth

                RadialGradient(
                    colors: [
                        .clear,
                        .black.opacity(0.45),
                    ],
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
