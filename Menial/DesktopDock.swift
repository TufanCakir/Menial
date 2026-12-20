//
//  DesktopDock.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

struct DesktopDock: View {

    let onOpen: (DesktopApp) -> Void

    @Environment(\.horizontalSizeClass)
    private var sizeClass

    private var iconSize: CGFloat {
        sizeClass == .compact ? 46 : 58
    }

    var body: some View {

        HStack(spacing: 14) {

            ForEach(DesktopApp.allCases) { app in

                Button {

                    onOpen(app)

                } label: {

                    Image(systemName: app.icon)
                        .font(
                            .system(
                                size: iconSize * 0.48,
                                weight: .medium
                            )
                        )
                        .foregroundStyle(.white)
                        .frame(
                            width: iconSize,
                            height: iconSize
                        )
                        .background(
                            app.color.gradient,
                            in: RoundedRectangle(
                                cornerRadius: 15
                            )
                        )
                }
                .buttonStyle(.plain)
                .accessibilityLabel(app.title)
                #if os(macOS)
                    .help(app.title)
                #endif
            }
        }
        .padding(12)
        .background(
            .ultraThinMaterial,
            in: RoundedRectangle(cornerRadius: 25)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 25)
                .stroke(.white.opacity(0.15))
        }
        .shadow(
            color: .black.opacity(0.25),
            radius: 15,
            y: 8
        )
    }
}

#Preview {
    DesktopDock { _ in }
}
