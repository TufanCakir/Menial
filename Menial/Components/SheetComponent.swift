//
//  SheetComponent.swift
//  Menial
//
//  Created by Tufan Cakir on 25.12.26.
//

enum SheetComponent {

    static let snippets: [CodeSnippet] = [

        CodeSnippet(
            id: "sheet",
            code: #"""
                .sheet(isPresented: $isOpen) {
                    Text("Sheet")
                    Text("Sheet")
                    Text("Sheet")
                    Text("Sheet")
                    Text("Sheet")
                    Text("Sheet")
                }
                """#
        )
    ]
}
