//
//  ComponentCategory.swift
//  Menial
//
//  Created by Tufan Cakir on 22.12.26.
//

import SwiftUI

enum ComponentCategory: String, CaseIterable, Identifiable {

    case button = "Button"
    case text = "Text"
    case textField = "TextField"

    var id: String { rawValue }

    @MainActor
    var snippets: [CodeSnippet] {
        switch self {
        case .button: ButtonComponent.snippets
        case .text: TextComponent.snippets
        case .textField: TextFieldCombonent.snippets
        }
    }

    @MainActor
    static var allSnippets: [CodeSnippet] {
        allCases.flatMap(\.snippets)
    }

    @MainActor
    var destination: some View {
        SnippetListView(snippets: snippets)
    }
}

#Preview {
    StartView()
        .preferredColorScheme(.dark)
}
