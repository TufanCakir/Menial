//
//  AlertComponent.swift
//  Menial
//
//  Created by Tufan Cakir on 26.12.26.
//

enum AlertComponent {

    static let snippets: [CodeSnippet] = [

        CodeSnippet(
            id: "alert",
            code: #"""
                .alert(isPresented: $showAlert) {
                   Alert(title: Text("Beim Speichern ist ein Fehler aufgetreten."),
                   message: Text("Es besteht keine Internetverbindung.")
                  )
                }
                """#
        )
    ]
}
