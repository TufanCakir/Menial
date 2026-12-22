//
//  CopyButtonView.swift
//  Menial
//
//  Created by Tufan Cakir on 21.12.26.
//

import SwiftUI

#if os(macOS)
    import AppKit
#elseif os(iOS)
    import UIKit
#endif

struct CopyButtonView: View {

    let textToCopy: String

    @State private var isCopied = false

    var body: some View {

        Button(action: copyToClipboard) {

            Group {
                if isCopied {
                    Text("Copied")
                } else {
                    Text("Copy")
                }
            }
            .padding()
            .menialSurface()
            .contentShape(RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
        .foregroundStyle(isCopied ? .green : MenialTheme.accent)
        .disabled(isCopied)
        .animation(.default, value: isCopied)
        .task(id: isCopied) {

            guard isCopied else { return }

            try? await Task.sleep(for: .seconds(2))

            guard !Task.isCancelled else { return }

            isCopied = false
        }
    }

    private func copyToClipboard() {

        #if os(macOS)

            let pasteboard = NSPasteboard.general
            pasteboard.clearContents()

            guard pasteboard.setString(textToCopy, forType: .string) else {
                return
            }

        #elseif os(iOS)

            UIPasteboard.general.string = textToCopy

        #else
            return
        #endif

        isCopied = true
    }
}

#Preview {
    ZStack {
        MenialBackground()

        CopyButtonView(textToCopy: "Hello, Menial!")
    }
    .preferredColorScheme(.dark)
}
