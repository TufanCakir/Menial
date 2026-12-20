//
//  ApplicationView.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

struct ApplicationView: View {

    let app: DesktopApp

    var body: some View {

        switch app {

        case .files:
            FilesView()

        case .terminal:
            TerminalView()

        case .browser:
            BrowserView()

        case .settings:
            SettingsView()
        }
    }
}
