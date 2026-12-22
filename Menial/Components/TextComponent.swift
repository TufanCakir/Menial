//
//  TextComponent.swift
//  Menial
//
//  Created by Tufan Cakir on 22.12.26.
//

enum TextComponent {

    static let snippets: [CodeSnippet] = [

        CodeSnippet(
            id: "titleText",
            code: #"""
                Text("Title")
                    .font(.title)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityLabel("Title")
                """#
        ),
        CodeSnippet(
            id: "title2Text",
            code: #"""
                Text("Title2")
                    .font(.title2)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityLabel("Title2")
                """#
        ),
        CodeSnippet(
            id: "title3Text",
            code: #"""
                Text("Title3")
                    .font(.title3)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityLabel("Title3")
                """#
        ),
        CodeSnippet(
            id: "largeTitleText",
            code: #"""
                Text("Large Title")
                    .font(.largeTitle)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityLabel("Large Title")
                """#
        ),
        CodeSnippet(
            id: "calloutText",
            code: #"""
                Text("Callout")
                    .font(.callout)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityLabel("Callout")
                """#
        ),
        CodeSnippet(
            id: "captionText",
            code: #"""
                Text("Caption")
                    .font(.caption)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityLabel("Caption")
                """#
        ),
        CodeSnippet(
            id: "caption2Text",
            code: #"""
                Text("Caption2")
                    .font(.caption2)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityLabel("Caption2")
                """#
        ),
        CodeSnippet(
            id: "footnoteText",
            code: #"""
                Text("Footnote")
                    .font(.footnote)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityLabel("Footnote")
                """#
        ),
        CodeSnippet(
            id: "headlineText",
            code: #"""
                Text("Headline")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityLabel("Headline")
                """#
        ),
        CodeSnippet(
            id: "subheadlineText",
            code: #"""
                Text("Subheadline")
                    .font(.subheadline)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityLabel("Subheadline")
                """#
        ),
        CodeSnippet(
            id: "defaultText",
            code: #"""
                Text("Default")
                    .font(.default)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .accessibilityLabel("Default")
                """#
        ),
    ]
}
