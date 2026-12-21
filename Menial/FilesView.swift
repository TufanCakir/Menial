//
//  FilesView.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

struct FilesView: View {

    private let folders = [
        "Applications",
        "Documents",
        "Downloads",
        "Pictures",
        "Music",
        "System",
    ]

    private let columns = [
        GridItem(.adaptive(minimum: 110))
    ]

    var body: some View {

        ScrollView {

            LazyVGrid(
                columns: columns,
                spacing: 24
            ) {

                ForEach(folders, id: \.self) { folder in

                    VStack(spacing: 8) {

                        Image(systemName: "folder.fill")
                            .font(.system(size: 55))
                            .foregroundStyle(MenialTheme.accent.gradient)

                        Text(folder)
                            .font(.caption)
                    }
                }
            }
            .padding(24)
        }
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
    }
}

#Preview {
    FilesView()
}
