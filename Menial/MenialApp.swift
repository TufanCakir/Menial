//
//  MenialApp.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

@main
struct MenialApp: App {

    var body: some Scene {

        WindowGroup {
            DesktopView()
                .menialTheme()
        }
        #if os(macOS)
            .defaultSize(width: 1280, height: 800)
        #endif

        #if os(macOS)

            Window("Terminal", id: DesktopApp.terminal.id) {
                TerminalView()
                    .menialTheme()
            }
            .defaultSize(width: 700, height: 450)

            Window("Browser", id: DesktopApp.browser.id) {
                BrowserView()
                    .menialTheme()
            }
            .defaultSize(width: 1000, height: 700)

            Window("Dateien", id: DesktopApp.files.id) {
                FilesView()
                    .menialTheme()
            }
            .defaultSize(width: 800, height: 500)

            Window("Einstellungen", id: DesktopApp.settings.id) {
                SettingsView()
                    .menialTheme()
            }
            .defaultSize(width: 600, height: 450)

        #endif
    }
}
