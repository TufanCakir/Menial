//
//  BrowserView.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

struct BrowserView: View {

    var body: some View {

        ContentUnavailableView(
            "Browser",
            systemImage: "globe",
            description: Text(
                "WebKit-Integration folgt."
            )
        )
    }
}
