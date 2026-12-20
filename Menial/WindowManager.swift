//
//  WindowManager.swift
//  Menial
//
//  Created by Tufan Cakir on 20.12.26.
//

import Observation
import SwiftUI

@MainActor
@Observable
final class WindowManager {

    var windows: [DesktopApp] = []

    var activeApp: DesktopApp?

    func open(_ app: DesktopApp) {

        windows.removeAll { $0 == app }

        windows.append(app)
    }

    func close(_ app: DesktopApp) {

        windows.removeAll { $0 == app }
    }

    func focus(_ app: DesktopApp) {

        open(app)
    }

    func closeAll() {

        windows.removeAll()
        activeApp = nil
    }
}
