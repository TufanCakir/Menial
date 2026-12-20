//
//  VirtualWindow.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

struct VirtualWindow: View {

    let app: DesktopApp
    let availableSize: CGSize

    let onClose: () -> Void
    let onFocus: () -> Void

    @State private var offset: CGSize = .zero

    @GestureState
    private var dragOffset: CGSize = .zero

    @State private var maximized = false

    private var windowWidth: CGFloat {

        let width = max(1, availableSize.width - 32)

        return maximized ? width : min(650, width)
    }

    private var windowHeight: CGFloat {

        let height = max(1, availableSize.height - 180)

        return maximized ? height : min(450, height)
    }

    var body: some View {

        VStack(spacing: 0) {

            titleBar

            Divider()

            ApplicationView(app: app)
                .frame(
                    maxWidth: .infinity,
                    maxHeight: .infinity
                )
        }
        .frame(
            width: windowWidth,
            height: windowHeight
        )
        .background(.regularMaterial)
        .clipShape(
            RoundedRectangle(cornerRadius: 18)
        )
        .overlay {
            RoundedRectangle(cornerRadius: 18)
                .stroke(.white.opacity(0.15))
        }
        .shadow(
            color: .black.opacity(0.35),
            radius: 25,
            y: 12
        )
        .offset(currentOffset)
        .simultaneousGesture(
            TapGesture()
                .onEnded {
                    onFocus()
                }
        )
    }

    private var titleBar: some View {

        HStack {

            Button {

                onClose()

            } label: {

                Circle()
                    .fill(.red)
                    .frame(width: 16, height: 16)
            }
            .accessibilityLabel("Schließen")

            Button {

                withAnimation {
                    maximized.toggle()
                    offset = .zero
                }

            } label: {

                Circle()
                    .fill(.green)
                    .frame(width: 16, height: 16)
            }
            .accessibilityLabel("Fenstergröße ändern")

            HStack {

                Spacer()

                Label(
                    app.title,
                    systemImage: app.icon
                )
                .font(.headline)

                Spacer()
            }
            .contentShape(Rectangle())
            .gesture(windowDrag)
        }
        .buttonStyle(.plain)
        .padding(14)
        .background(.thinMaterial)
    }

    private var currentOffset: CGSize {

        guard !maximized else {
            return .zero
        }

        return clamped(
            CGSize(
                width: offset.width + dragOffset.width,
                height: offset.height + dragOffset.height
            )
        )
    }

    private var windowDrag: some Gesture {

        DragGesture(coordinateSpace: .global)

            .updating($dragOffset) { value, state, _ in

                guard !maximized else { return }

                state = value.translation
            }

            .onEnded { value in

                guard !maximized else { return }

                onFocus()

                offset = clamped(
                    CGSize(
                        width: offset.width
                            + value.translation.width,
                        height: offset.height
                            + value.translation.height
                    )
                )
            }
    }

    private func clamped(_ value: CGSize) -> CGSize {

        let maxX = max(
            0,
            (availableSize.width - windowWidth) / 2
        )

        let maxY = max(
            0,
            (availableSize.height - windowHeight) / 2 - 90
        )

        return CGSize(
            width: min(max(value.width, -maxX), maxX),
            height: min(max(value.height, -maxY), maxY)
        )
    }
}
