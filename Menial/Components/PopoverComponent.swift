//
//  PopoverComponent.swift
//  Menial
//
//  Created by Tufan Cakir on 25.12.26.
//

enum PopoverComponent {

    static let snippets: [CodeSnippet] = [

        CodeSnippet(
            id: "popover",
            code: #"""
                .popover(isPresented: $isOpen) {
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    .presentationCompactAdaptation(.popover)
                }
                """#
        ),
        CodeSnippet(
            id: "sheet",
            code: #"""
                .popover(isPresented: $isOpen) {
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    .presentationCompactAdaptation(.sheet)
                }
                """#
        ),
        CodeSnippet(
            id: "fullScreenCover",
            code: #"""
                .popover(isPresented: $isOpen) {
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    .presentationCompactAdaptation(.fullScreenCover)
                }
                """#
        ),
        CodeSnippet(
            id: "none",
            code: #"""
                .popover(isPresented: $isOpen) {
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    .presentationCompactAdaptation(.none)
                }
                """#
        ),
        CodeSnippet(
            id: "automatic",
            code: #"""
                .popover(isPresented: $isOpen) {
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    Text("Popover")
                    .presentationCompactAdaptation(.automatic)
                }
                """#
        ),
    ]
}
