//
//  TerminalView.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

struct TerminalView: View {

    @State private var command = ""

    @State private var output: [String] = [
        "Menial 1.0",
        "Type 'help' to begin.",
        "",
    ]

    var body: some View {

        VStack(spacing: 0) {

            ScrollView {

                LazyVStack(
                    alignment: .leading,
                    spacing: 6
                ) {

                    ForEach(
                        output.indices,
                        id: \.self
                    ) { index in

                        Text(output[index])
                            .textSelection(.enabled)
                    }
                }
                .frame(
                    maxWidth: .infinity,
                    alignment: .leading
                )
                .padding()
            }

            Divider()

            HStack {

                Text("tufan@Menial:~ $")
                    .foregroundStyle(MenialTheme.accent)

                TextField("", text: $command)
                    .textFieldStyle(.plain)
                    .onSubmit {
                        execute()
                    }
                    #if os(iOS)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                    #endif
            }
            .padding()
        }
        .font(.system(.body, design: .monospaced))
        .foregroundStyle(MenialTheme.highlight)
        .background(MenialTheme.console)
    }

    private func execute() {

        let input = command.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        command = ""

        guard !input.isEmpty else { return }

        output.append("$ \(input)")

        switch input {

        case "help":

            output.append(
                """
                help     Show commands
                clear    Clear terminal
                date     Current date
                whoami   Current user
                ls       List directories
                version  System version
                """
            )

        case "clear":

            output.removeAll()

        case "date":

            output.append(Date().formatted())

        case "whoami":

            output.append("Tufan")

        case "ls":

            output.append(
                "Applications  Documents  System"
            )

        case "version":

            output.append("Menial 1.0")

        default:

            output.append(
                "Command not found: \(input)"
            )
        }
    }
}
