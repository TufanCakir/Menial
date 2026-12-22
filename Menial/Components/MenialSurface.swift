//
//  MenialSurface.swift
//  Menial
//
//  Created by Tufan Cakir on 22.12.26.
//

import SwiftUI

struct MenialSurface: ViewModifier {

    var cornerRadius: CGFloat = 16
    var lineWidth: CGFloat = 3

    func body(content: Content) -> some View {

        let shape = RoundedRectangle(
            cornerRadius: cornerRadius
        )

        content
            .background(
                MenialTheme.wallpaper,
                in: shape
            )
            .overlay {
                shape.strokeBorder(
                    MenialTheme.border,
                    lineWidth: lineWidth
                )
            }
    }
}

extension View {

    func menialSurface(
        cornerRadius: CGFloat = 16,
        lineWidth: CGFloat = 3
    ) -> some View {

        modifier(
            MenialSurface(
                cornerRadius: cornerRadius,
                lineWidth: lineWidth
            )
        )
    }
}
