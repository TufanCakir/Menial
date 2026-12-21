//
//  DesktopDock.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

struct DesktopDock: View {

    let onOpen: (DesktopApp) -> Void

    var body: some View {

        HStack {

            ForEach(DesktopApp.allCases) { app in

                Button {
                    onOpen(app)
                } label: {

                    Image(systemName: app.icon)
                        .resizable()
                        .foregroundStyle(MenialTheme.metal)
                        .padding()
                        .aspectRatio(1, contentMode: .fit)
                        .background(
                            MenialTheme.iconBackground(for: app),
                            in: RoundedRectangle(
                                cornerRadius: MenialTheme.iconRadius
                            )
                        )
                        .overlay {
                            RoundedRectangle(
                                cornerRadius: MenialTheme.iconRadius
                            )
                            .strokeBorder(MenialTheme.border)
                        }
                }

                .buttonStyle(.plain)
                .frame(maxWidth: .infinity)
                .accessibilityLabel(app.title)

                #if os(macOS)
                    .help(app.title)
                #endif
            }
        }
        .frame(maxWidth: .infinity)
        .padding()
        .padding(.horizontal)
        .glassEffect()
    }
}

#Preview {
    DesktopDock { _ in }
}
