//
//  SnippetListView.swift
//  Menial
//
//  Created by Tufan Cakir on 22.12.26.
//

import SwiftUI

struct SnippetListView: View {

    let snippets: [CodeSnippet]

    var body: some View {

        List(snippets) { snippet in

            CodeSnippetView(
                code: snippet.code
            )
            .padding(.vertical, 12)
            .listRowBackground(Color.clear)
            .listRowSeparator(.hidden)
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .scrollIndicators(.hidden)
        .background {
            MenialBackground()
        }
    }
}

#Preview {
    SnippetListView(
        snippets: ComponentCategory.allSnippets
    )
    .preferredColorScheme(.dark)
}
