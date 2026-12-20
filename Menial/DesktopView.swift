//
//  DesktopView.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

#if os(iOS)
    import UIKit
#endif

struct DesktopView: View {

    @State private var manager = WindowManager()

    #if os(macOS)
        @Environment(\.openWindow)
        private var openWindow
    #endif

    var body: some View {

        GeometryReader { geometry in

            ZStack {

                DesktopBackground()

                VStack {

                    menuBar

                    Spacer()
                }

                ForEach(manager.windows) { app in

                    VirtualWindow(
                        app: app,
                        availableSize: geometry.size,
                        onClose: {
                            manager.close(app)
                        },
                        onFocus: {
                            manager.focus(app)
                        }
                    )
                    .transition(
                        .scale(scale: 0.9)
                            .combined(with: .opacity)
                    )
                }

                VStack {

                    Spacer()

                    DesktopDock { app in
                        launch(app)
                    }
                    .padding(.bottom, 16)
                }
            }
            .animation(
                .easeInOut(duration: 0.2),
                value: manager.windows
            )
        }
        #if os(iOS)
            .fullScreenCover(item: $manager.activeApp) { app in

                NavigationStack {

                    ApplicationView(app: app)
                    .navigationTitle(app.title)
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {

                        ToolbarItem(placement: .cancellationAction) {

                            Button("Schließen") {
                                manager.activeApp = nil
                            }
                        }
                    }
                }
            }
        #endif
    }

    private var menuBar: some View {

        HStack(spacing: 12) {

            Image(systemName: "square.grid.2x2.fill")

            Text("Menial OS")
                .fontWeight(.semibold)

            Spacer()

            TimelineView(
                .periodic(from: .now, by: 1)
            ) { context in

                Text(context.date, style: .time)
                    .monospacedDigit()
            }
        }
        .font(.system(size: 14))
        .foregroundStyle(.white)
        .padding(.horizontal, 18)
        .padding(.vertical, 10)
        .background(.black.opacity(0.25))
    }

    private func launch(_ app: DesktopApp) {

        #if os(macOS)

            openWindow(id: app.id)

        #elseif os(iOS)

            if UIDevice.current.userInterfaceIdiom == .pad {

                manager.open(app)

            } else {

                manager.activeApp = app
            }

        #endif
    }
}

#Preview {
    DesktopView()
}
