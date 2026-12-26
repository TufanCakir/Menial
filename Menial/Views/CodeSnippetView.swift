//
//  CodeSnippetView.swift
//  Menial
//
//  Created by Tufan Cakir on 21.12.26.
//

import SwiftUI

struct CodeSnippetView: View {

    let code: String

    private static let keywords: Set<String> = [
        "struct", "class", "enum", "protocol", "extension",
        "var", "let", "func", "return", "if", "else", "switch",
        "case", "for", "in", "guard", "import", "private",
        "some", "true", "false",
    ]

    private static let identifiers: Set<String> = [
        "Button", "Text", "View", "VStack", "HStack", "ZStack",
        "Color", "String", "Int", "Double", "Bool",
        "RoundedRectangle", "accessibilityLabel",
        "multilineTextAlignment", "print", "buttonStyle",
        "padding", "frame", "overlay", "stroke", "font",
        "foregroundStyle", "background", "borderedProminent",
        "bordered", "glass", "glassProminent", "borderless",
        "automatic", "plain", "leading", "body", "monospaced",
        "infinity", "blue", "primary", "black", "white", "center", "title",
        "title2",
        "title3", "largeTitle", "callout", "caption", "caption2", "footnote",
        "headline", "subheadline", "default", "TextField", "text", "width",
        "height", "textFieldStyle", "roundedBorder", "LinearGradient", "colors",
        "Gradient", "startPoint", "endPoint", "RadialGradient", "startRadius",
        "endRadius", "AngularGradient", "EllipticalGradient",
        "startRadiusFraction", "endRadiusFraction", "top", "bottom", "gradient",
        "sheet", "isPresented", "isOpen", "OnboardingView", "onComplete",
        "popover", "Popover", "presentationCompactAdaptation",
        "fullScreenCover", "Alert", "alert", "message", "none",
    ]

    private static let operators: Set<String> = [
        "+", "-", "*", "/", "%",
        "=", "==", "!=", "<", ">",
        "<=", ">=", "&&", "||",
        "!", "?", "??", "->",
        "+=", "-=", "*=", "/=",
        "&", "|", "^", "~",
    ]

    private static let brackets: Set<String> = [
        "(", ")", "[", "]", "{", "}",
    ]

    private let shape = RoundedRectangle(cornerRadius: 12)

    var body: some View {

        VStack(alignment: .trailing, spacing: 12) {

            CopyButtonView(textToCopy: code)

            Text(highlightedCode)
                .font(.body.monospaced())
                .textSelection(.enabled)
                .multilineTextAlignment(.leading)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
                .frame(
                    maxWidth: .infinity,
                    alignment: .leading
                )
                .padding()
                .background(MenialTheme.wallpaper, in: shape)
                .overlay {
                    shape.strokeBorder(
                        MenialTheme.border,
                        lineWidth: 3
                    )
                }
        }
    }

    private var codeContent: some View {

        Text(highlightedCode)
            .font(.body.monospaced())
            .textSelection(.enabled)
            .fixedSize(horizontal: false, vertical: true)
    }

    private var highlightedCode: AttributedString {

        var result = AttributedString(code)
        result.foregroundColor = .white

        let pattern =
            #/"(?:\\.|[^"\\])*"|//[^\n]*|\$\w+|@\w+|\b\d+(?:\.\d+)?\b|\b\w+\b|==|!=|<=|>=|&&|\|\||\?\?|->|\+=|-=|\*=|\/=|[+\-*\/%=<>!&|?^~$@]|[()\[\]{}]|[.,:;]/#

        for match in code.matches(of: pattern) {

            let word = String(match.output)

            guard let range = Range(match.range, in: result) else {
                continue
            }

            if word.hasPrefix("//") {

                result[range].foregroundColor = .green.opacity(0.7)

            } else if word.hasPrefix("\"") {

                result[range].foregroundColor = .orange

            } else if word.hasPrefix("$") {

                result[range].foregroundColor = .pink

            } else if word.hasPrefix("@") {

                result[range].foregroundColor = .purple

            } else if Double(word) != nil {

                result[range].foregroundColor = .mint

            } else if Self.keywords.contains(word) {

                result[range].foregroundColor = .indigo
                result[range].font = .body.monospaced().weight(.semibold)

            } else if Self.identifiers.contains(word) {

                result[range].foregroundColor = MenialTheme.accent

            } else if Self.operators.contains(word) {

                result[range].foregroundColor = .yellow

            } else if Self.brackets.contains(word) {

                result[range].foregroundColor = MenialTheme.silver

            } else if [".", ",", ":", ";"].contains(word) {

                result[range].foregroundColor = .gray
            }
        }

        return result
    }
}

#Preview {
    ZStack {
        MenialBackground()
        CodeSnippetView(
            code: """
                Button("Save") {
                    print("Saved")
                }
                .buttonStyle(.borderedProminent)
                """
        )
        .padding()
        .preferredColorScheme(.dark)
    }
}
