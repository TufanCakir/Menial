//
//  DesktopApp.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import SwiftUI

enum DesktopApp: String, CaseIterable, Identifiable {

    case files
    case terminal
    case browser
    case settings

    var id: String {
        rawValue
    }

    var title: String {
        switch self {
        case .files:
            "Dateien"
        case .terminal:
            "Terminal"
        case .browser:
            "Browser"
        case .settings:
            "Einstellungen"
        }
    }

    var icon: String {
        switch self {
        case .files:
            "folder.fill"
        case .terminal:
            "terminal.fill"
        case .browser:
            "globe"
        case .settings:
            "gearshape.fill"
        }
    }

    var color: Color {
        switch self {
        case .files:
            .blue
        case .terminal:
            .black
        case .browser:
            .indigo
        case .settings:
            .gray
        }
    }
}
