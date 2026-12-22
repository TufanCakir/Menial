//
//  TextFieldCombonent.swift
//  Menial
//
//  Created by Tufan Cakir on 22.12.26.
//

enum TextFieldCombonent {

    static let snippets: [CodeSnippet] = [

        CodeSnippet(
            id: "automaticTextField",
            code: #"""
                 TextField("Automatic", text: $text)
                    .frame(width: 400, height: 100)
                    .background(.white)
                    .textFieldStyle(.automatic)
                """#
        ),

        CodeSnippet(
            id: "plainTextField",
            code: #"""
                 TextField("Plain", text: $text)
                    .frame(width: 400, height: 100)
                    .background(.white)
                    .textFieldStyle(.plain)
                """#
        ),
        CodeSnippet(
            id: "roundedBorderTextField",
            code: #"""
                 TextField("RoundedBorder", text: $text)
                    .frame(width: 400, height: 100)
                    .background(.white)
                    .textFieldStyle(.roundedBorder)
                """#
        ),
        CodeSnippet(
            id: "borderedTextField",
            code: #"""
                 TextField("Bordered", text: $text)
                    .frame(width: 400, height: 100)
                    .background(.white)
                    .textFieldStyle(.bordered)
                """#
        ),
    ]
}
