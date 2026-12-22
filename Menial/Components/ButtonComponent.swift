//
//  ButtonComponent.swift
//  Menial
//
//  Created by Tufan Cakir on 21.12.26.
//

enum ButtonComponent {

    static let snippets: [CodeSnippet] = [

        CodeSnippet(
            id: "borderedProminentButton",
            code: #"""
                Button("Bordered Prominent") {
                    print("Bordered Prominent")
                }
                .buttonStyle(.borderedProminent)
                """#
        ),

        CodeSnippet(
            id: "borderedButton",
            code: #"""
                Button("Bordered") {
                    print("Bordered")
                }
                .buttonStyle(.bordered)
                """#
        ),

        CodeSnippet(
            id: "glassButton",
            code: #"""
                Button("Glass") {
                    print("Glass")
                }
                .buttonStyle(.glass)
                """#
        ),
        CodeSnippet(
            id: "glassProminentButton",
            code: #"""
                Button("Glass Prominent") {
                    print("Glass Prominent")
                }
                .buttonStyle(.glassProminent)
                """#
        ),
        CodeSnippet(
            id: "borderlessButton",
            code: #"""
                Button("Borderless") {
                    print("Borderless")
                }
                .buttonStyle(.borderless)
                """#
        ),
        CodeSnippet(
            id: "automaticButton",
            code: #"""
                Button("Automatic") {
                    print("Automatic")
                }
                .buttonStyle(.automatic)
                """#
        ),
        CodeSnippet(
            id: "plainButton",
            code: #"""
                Button("Plain") {
                    print("Plain")
                }
                .buttonStyle(.plain)
                """#
        ),
    ]
}
