//
//  SettingsView.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

struct SettingsView: View {

    @AppStorage("systemSounds")
    private var systemSounds = true

    @AppStorage("bootAnimation")
    private var bootAnimation = true

    @AppStorage("userName")
    private var userName = "Tufan"

    var body: some View {

        Form {

            Section("Benutzer") {

                TextField(
                    "Benutzername",
                    text: $userName
                )
            }

            Section("System") {

                Toggle(
                    "Systemtöne",
                    isOn: $systemSounds
                )

                Toggle(
                    "Bootanimation",
                    isOn: $bootAnimation
                )
            }

            Section("Informationen") {

                LabeledContent(
                    "System",
                    value: "Menial OS"
                )

                LabeledContent(
                    "Version",
                    value: "1.0"
                )
            }
        }
        .formStyle(.grouped)
        .scrollContentBackground(.hidden)
    }
}
