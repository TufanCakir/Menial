//
//  StartView.swift
//  Menial
//
//  Created by Tufan Cakir on 21.12.26.
//

import SwiftUI

struct StartView: View {

    @State private var showAlert = false

    @AppStorage("appLanguage") private var appLanguage = "system"
    @State private var text = ""

    private var filteredCategories: [ComponentCategory] {

        if text.isEmpty {
            return ComponentCategory.allCases
        }

        return ComponentCategory.allCases.filter {
            $0.rawValue.localizedCaseInsensitiveContains(text)
        }
    }

    var body: some View {

        NavigationStack {

            List(filteredCategories) { category in

                NavigationLink {
                    category.destination
                } label: {

                    Text(category.rawValue)
                        #if os(macOS)
                            .font(.title2.bold())
                            .frame(
                                maxWidth: .infinity,
                                minHeight: 40,
                                alignment: .leading
                            )
                        #else
                            .font(.headline)
                        #endif
                }
                .padding()
                #if os(macOS)
                    .frame(maxWidth: .infinity, alignment: .leading)
                #endif
                .menialSurface()
                .listRowBackground(Color.clear)
                .listRowSeparator(.hidden)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .foregroundStyle(MenialTheme.accent)
            .background {
                MenialBackground()
            }
            .searchable(
                text: $text,
                placement: .toolbar,
                prompt: "Search Components"
            )
            .searchPresentationToolbarBehavior(.avoidHidingContent)
            .toolbar {

                ToolbarItem(placement: .automatic) {

                    Menu {

                        Picker("Language", selection: $appLanguage) {

                            Text("System")
                                .tag("system")

                            Text("English")
                                .tag("en")

                            Text("German")
                                .tag("de")
                        }

                    } label: {
                        Label("Language", systemImage: "globe")
                    }
                }
            }
            .tint(MenialTheme.accent)
        }
    }
}

#Preview {
    StartView()
        .preferredColorScheme(.dark)
}
